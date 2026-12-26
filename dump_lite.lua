--[[
  Kaitun Lite data dump (Blox Fruits) - v0.3 adds fruit stock/inventory/version label/held tools
  Reads the CURRENT game (mob spawns, quest NPCs, quest table if the game has one)
  and saves it to a file, so the kaitun never depends on outdated coordinates.

  Run it ONCE in each sea (Sea 1, Sea 2, Sea 3), on any account, standing still.
  Then send me the files:   kaitun_dump_sea1.json, kaitun_dump_sea2.json, kaitun_dump_sea3.json
  (Delta: they are saved in the executor's "workspace" folder. A copy also goes to your
  clipboard, so you can paste it into a chat/notes app if you can't find the file.)
]]

local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")
if not game:IsLoaded() then game.Loaded:Wait() end
local player = Players.LocalPlayer

local SEA = ({ [2753915549] = "sea1", [4442272183] = "sea2", [7449423635] = "sea3" })[game.PlaceId] or tostring(game.PlaceId)

local function round(n) return math.floor(n * 10 + 0.5) / 10 end
local function pos(inst)
	local ok, p = pcall(function() return inst:GetPivot().Position end)
	return ok and { round(p.X), round(p.Y), round(p.Z) } or nil
end
local function names(parent)
	local t = {}
	if parent then for _, c in ipairs(parent:GetChildren()) do t[#t + 1] = c.Name .. " [" .. c.ClassName .. "]" end end
	return t
end

-- generic safe serializer for the quest module (depth and size limited)
local budget = 20000
local function ser(v, depth)
	budget -= 1
	if budget <= 0 then return "..." end
	local t = typeof(v)
	if t == "number" or t == "string" or t == "boolean" then return v end
	if t == "Vector3" then return { round(v.X), round(v.Y), round(v.Z) } end
	if t == "CFrame" then return { round(v.X), round(v.Y), round(v.Z) } end
	if t == "table" and depth < 5 then
		local arr, isArr = {}, true
		local n = 0
		for k in pairs(v) do n += 1; if typeof(k) ~= "number" then isArr = false end end
		if isArr and n == #v then
			for i = 1, #v do arr[i] = ser(v[i], depth + 1) end
			return arr
		end
		local d = {}
		for k, val in pairs(v) do d[tostring(k)] = ser(val, depth + 1) end
		return d
	end
	return "<" .. t .. ">"
end

local out = {
	sea = SEA,
	placeId = game.PlaceId,
	level = pcall(function() return player.Data.Level.Value end) and player.Data.Level.Value or nil,
	team = tostring(player.Team),
	workspaceChildren = names(workspace),
	worldOriginChildren = names(workspace:FindFirstChild("_WorldOrigin")),
	replicatedStorageChildren = names(RS),
	spawns = {}, enemies = {}, npcs = {},
}

-- mob spawn points
pcall(function()
	for _, s in ipairs(workspace._WorldOrigin.EnemySpawns:GetChildren()) do
		out.spawns[#out.spawns + 1] = { name = s.Name, class = s.ClassName, pos = pos(s) }
	end
end)

-- mobs currently loaded
pcall(function()
	for _, m in ipairs(workspace.Enemies:GetChildren()) do
		local h = m:FindFirstChildOfClass("Humanoid")
		out.enemies[#out.enemies + 1] = { name = m.Name, pos = pos(m), maxHealth = h and h.MaxHealth or nil }
	end
end)

-- NPCs (quest givers are in here)
pcall(function()
	for _, n in ipairs(workspace.NPCs:GetChildren()) do
		out.npcs[#out.npcs + 1] = { name = n.Name, class = n.ClassName, pos = pos(n) }
	end
end)

-- does the game ship its own quest table?
local okq, quests = pcall(function() return require(RS:FindFirstChild("Quests")) end)
out.questsModuleFound = okq and type(quests) == "table"
if out.questsModuleFound then out.questsModule = ser(quests, 0) end


-- Lite additions: fruit lists + devil fruit + version label (names come from the LIVE game)
pcall(function()
	local CommF = RS.Remotes.CommF_
	local stock = CommF:InvokeServer("GetFruits")
	out.dealerStock = ser(stock, 0)
	local inv = CommF:InvokeServer("getInventoryFruits")
	out.inventoryFruits = ser(inv, 0)
end)
out.devilFruit = pcall(function() return player.Data.DevilFruit.Value end) and player.Data.DevilFruit.Value or nil
pcall(function()
	for _, d in ipairs(player.PlayerGui:GetDescendants()) do
		if d:IsA("TextLabel") and d.Text:match("^v%d+%.%d+%.%d+") then
			out.versionLabel = d.Text
			out.versionLabelPath = d:GetFullName()
			break
		end
	end
end)
pcall(function()
	local held = {}
	for _, src in ipairs({ player.Backpack, player.Character }) do
		for _, x in ipairs(src:GetChildren()) do
			if x:IsA("Tool") then
				local kids = {}
				for _, c in ipairs(x:GetChildren()) do kids[#kids + 1] = c.Name .. " [" .. c.ClassName .. "]" end
				held[#held + 1] = { name = x.Name, tip = x.ToolTip, children = kids }
			end
		end
	end
	out.heldTools = held
end)

local json = HttpService:JSONEncode(out)
local file = "kaitun_dump_" .. SEA .. ".json"
local saved = pcall(function() writefile(file, json) end)
local copied = pcall(function() setclipboard(json) end)

print(("[KT dump] %s | spawns %d | enemies %d | npcs %d | quests module: %s"):format(
	SEA, #out.spawns, #out.enemies, #out.npcs, tostring(out.questsModuleFound)))
print("[KT dump] saved to file:", saved and file or "NO (writefile missing)", "| copied to clipboard:", copied)
print("[KT dump] size (chars):", #json)
