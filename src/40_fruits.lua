-- fruits: buy / eat / store. Config uses CURRENT display names only (data/fruits.json).
-- Remote names confirmed from Xenon: getInventoryFruits, LoadFruit, StoreFruit, GetFruits,
-- PurchaseRawFruit. Entry fields (Name, Price) confirmed; OnSale/EatRemote are NOT verified.
local player = KT.player
local CFG, safe, log, remote = KT.CFG, KT.safe, KT.log, KT.remote
local F = {}
KT.fruits = F

local valid, byLower = {}, {}
local function lower(s) return string.lower(tostring(s)) end

-- validate config names once data is loaded; unknown names are dropped with a clear message
function F.validate()
	local d = KT.data.fruits
	if not d then return end
	local names = {}
	for _, f in ipairs(d.fruits) do
		valid[f.name] = f
		byLower[lower(f.name)] = f
		names[#names + 1] = f.name
	end
	local function clean(list, label)
		local out = {}
		for _, n in ipairs(list or {}) do
			local f = byLower[lower(n)]
			if f then
				out[#out + 1] = f.name
			else
				warn(("[KT] Fruits.%s: '%s' is not a current fruit name, ignored. Valid: %s"):format(label, tostring(n), table.concat(names, ", ")))
				KT.notify("error", "Unknown fruit in config", "'" .. tostring(n) .. "' ignored.")
			end
		end
		return out
	end
	CFG.Fruits.Buy.Targets = clean(CFG.Fruits.Buy.Targets, "Buy.Targets")
	CFG.Fruits.Eat.Targets = clean(CFG.Fruits.Eat.Targets, "Eat.Targets")
end

-- does a game entry name (e.g. "Bomb-Bomb" or "Bomb Fruit") belong to this display name?
function F.matches(gameName, display)
	local g = lower(gameName):gsub(" fruit$", "")
	local d = lower(display)
	if g == d or g == d .. "-" .. d then return true end
	local f = valid[display]
	if f and f.internal and lower(f.internal) == lower(gameName) then return true end
	local second = g:match("%-(.+)$")
	return second == d
end

local function rankOf(gameName, list)
	for i, n in ipairs(list) do if F.matches(gameName, n) then return i end end
end

local function heldFruitTools()
	local t = {}
	for _, src in ipairs({ player.Backpack, player.Character }) do
		if src then
			for _, x in ipairs(src:GetChildren()) do
				if x:IsA("Tool") and x.ToolTip == "Blox Fruit" then t[#t + 1] = x end
			end
		end
	end
	return t
end

local function currentFruit() return safe(function() return player.Data.DevilFruit.Value end, "") end

local debugged = {}
local function dumpOnce(tag, list)
	if debugged[tag] or not CFG.Debug then return end
	debugged[tag] = true
	local first = type(list) == "table" and list[1]
	if type(first) == "table" then
		local keys = {}
		for k, v in pairs(first) do keys[#keys + 1] = k .. "=" .. tostring(v) end
		log(tag, "first entry:", table.concat(keys, ", "))
	end
end

-- EAT: pick the best Eat.Targets fruit that outranks the current one
local function eat()
	local E = CFG.Fruits.Eat
	if not E.Enabled or #E.Targets == 0 then return end
	local curRank = rankOf(currentFruit(), E.Targets) or math.huge
	if curRank == 1 then return end -- already the top priority

	-- candidates: backpack first, then storage
	local pick, tool
	for _, t in ipairs(heldFruitTools()) do
		local r = rankOf(t.Name, E.Targets)
		if r and r < curRank and (not pick or r < pick.rank) then pick, tool = { rank = r, name = t.Name }, t end
	end
	if not pick and E.FromStorage then
		local inv = remote("getInventoryFruits")
		dumpOnce("inventory", inv)
		if type(inv) == "table" then
			for _, e in pairs(inv) do
				local r = rankOf(e.Name, E.Targets)
				if r and r < curRank and (not pick or r < pick.rank) then pick = { rank = r, name = e.Name, fromStorage = true } end
			end
		end
	end
	if not pick then return end

	KT.pauseCombat = true
	task.wait(0.5)
	if pick.fromStorage then
		remote("LoadFruit", pick.name)
		task.wait(1.5)
		for _, t in ipairs(heldFruitTools()) do
			if rankOf(t.Name, E.Targets) == pick.rank then tool = t end
		end
	end
	if tool then
		local h = KT.hum()
		if h then h:EquipTool(tool) end
		task.wait(0.7)
		local eatRemote = tool:FindFirstChild("EatRemote") -- NOT VERIFIED in this patch
		if eatRemote then
			pcall(function() eatRemote:InvokeServer() end)
			KT.notify("fruit", "Ate fruit", pick.name)
		else
			log("no EatRemote on", tool.Name, "- tool children:", table.concat((function()
				local n = {}
				for _, c in ipairs(tool:GetChildren()) do n[#n + 1] = c.Name end
				return n
			end)(), ","))
		end
	else
		log("could not find the fruit tool after LoadFruit:", pick.name)
	end
	KT.pauseCombat = false
end

-- STORE: put away held fruits that we do not want to keep in the backpack
local function storeOthers()
	if not CFG.Fruits.StoreOthers then return end
	local keep = CFG.Fruits.Eat
	local cur = currentFruit()
	for _, t in ipairs(heldFruitTools()) do
		-- never store the fruit we already ate (its power is a tool with the same name as Data.DevilFruit)
		if t.Name ~= cur and not (keep.Enabled and rankOf(t.Name, keep.Targets)) then
			local base = t.Name:gsub(" Fruit$", "")
			remote("StoreFruit", base .. "-" .. base, t) -- arg format partly VERIFIED (name); tool arg is a guess
			task.wait(1)
		end
	end
end

-- BUY: dealer stock via GetFruits, only Buy.Targets, under MaxPrice, keeping KeepBeli
local nextBuy = 0
local function buy()
	local B = CFG.Fruits.Buy
	if not B.Enabled or #B.Targets == 0 or os.clock() < nextBuy then return end
	nextBuy = os.clock() + 60
	local stock = remote("GetFruits")
	dumpOnce("stock", stock)
	if type(stock) ~= "table" then return end
	for _, want in ipairs(B.Targets) do
		for _, e in pairs(stock) do
			if F.matches(e.Name, want) and e.OnSale ~= false then
				local price = e.Price or (valid[want] and valid[want].beli) or math.huge
				if price <= B.MaxPrice and KT.beli() - price >= B.KeepBeli then
					KT.notify("fruit", "Buying fruit", ("%s for %d Beli"):format(want, price))
					remote("PurchaseRawFruit", e.Name)
					task.wait(2)
					return
				end
			end
		end
	end
end

function F.step()
	eat()
	storeOthers()
	buy()
end
