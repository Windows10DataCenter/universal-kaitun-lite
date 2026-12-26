-- core: env, config, log, helpers, http, webhook, data loader
local env = (getgenv and getgenv()) or _G
KT.env = env
if env.KT_RUNNING then
	warn("[KT] already running. To stop: getgenv().KT_RUNNING = false")
	return
end
env.KT_RUNNING = true

local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")
if not game:IsLoaded() then game.Loaded:Wait() end
local player = Players.LocalPlayer
KT.player, KT.RS, KT.Http = player, RS, HttpService

------------------------------------------------------------------------
-- CONFIG (user config is getgenv().KaitunConfig, merged over defaults)
------------------------------------------------------------------------
local DEFAULTS = {
	Team = "Pirates", -- "Pirates" or "Marines"
	Weapon = "Melee", -- Melee / Sword / Gun / Blox Fruit
	TweenSpeed = 280,
	HoverHeight = 6,
	BringMobs = false,
	Stats = { Melee = 1 }, -- weights; names: Melee Defense Sword Gun "Demon Fruit"
	RedeemCodes = true,
	BuyAbilities = { Geppo = true, Buso = true, Soru = true, Ken = true },
	Fruits = {
		Buy = { Enabled = false, Targets = {}, MaxPrice = 6000000, KeepBeli = 1000000 },
		Eat = { Enabled = false, FromStorage = true, Targets = {} }, -- Targets = priority list
		StoreOthers = true,
	},
	Performance = { LowResource = true, WhiteScreen = false, FpsCap = 20, LockFps = false, BoostFps = true },
	Webhook = { Enabled = false, Url = "", Events = { "levelup", "goal", "stuck", "error", "disconnect", "gate", "fruit" }, LevelEvery = 50 },
	Source = "", -- base URL of your hosted repo, e.g. https://raw.githubusercontent.com/you/repo/main/
	Debug = true,
}

local function merge(dst, src)
	for k, v in pairs(src) do
		if type(v) == "table" and type(dst[k]) == "table" and next(v) ~= nil and #v == 0 and #dst[k] == 0 then
			merge(dst[k], v)
		else
			dst[k] = v
		end
	end
	return dst
end
local function deepcopy(t)
	if type(t) ~= "table" then return t end
	local c = {}
	for k, v in pairs(t) do c[k] = deepcopy(v) end
	return c
end
local CFG = merge(deepcopy(DEFAULTS), env.KaitunConfig or {})
KT.CFG = CFG

------------------------------------------------------------------------
-- helpers
------------------------------------------------------------------------
function KT.running() return env.KT_RUNNING == true end
function KT.log(...) if CFG.Debug then print("[KT]", ...) end end

function KT.safe(fn, default)
	local ok, v = pcall(fn)
	if ok and v ~= nil then return v end
	return default
end
local safe = KT.safe

function KT.hrp() local c = player.Character return c and c:FindFirstChild("HumanoidRootPart") end
function KT.hum() local c = player.Character return c and c:FindFirstChildOfClass("Humanoid") end
function KT.alive()
	local h, r = KT.hum(), KT.hrp()
	return h ~= nil and r ~= nil and h.Health > 0
end
function KT.level() return safe(function() return player.Data.Level.Value end, 1) end
function KT.beli() return safe(function() return player.Data.Beli.Value end, 0) end
function KT.fragments() return safe(function() return player.Data.Fragments.Value end, 0) end

function KT.remote(...)
	if not KT.CommF then return nil end
	local args = { ... }
	local ok, res = pcall(function() return KT.CommF:InvokeServer(unpack(args)) end)
	if ok then return res end
	KT.log("remote failed:", args[1], res)
	return nil
end

KT.seaIndex = ({ [2753915549] = 1, [4442272183] = 2, [7449423635] = 3 })[game.PlaceId]

------------------------------------------------------------------------
-- status label
------------------------------------------------------------------------
KT.status = "Starting"
local label
function KT.setStatus(s)
	if s ~= KT.status then KT.log(s) end
	KT.status = s
	if label then label.Text = "KT | " .. s end
end
pcall(function()
	local parent = (gethui and gethui()) or game:GetService("CoreGui")
	local gui = Instance.new("ScreenGui")
	gui.Name = "KT_Status"
	gui.ResetOnSpawn = false
	label = Instance.new("TextLabel")
	label.Size = UDim2.new(0, 460, 0, 28)
	label.Position = UDim2.new(0.5, -230, 0, 6)
	label.BackgroundColor3 = Color3.fromRGB(16, 19, 26)
	label.BackgroundTransparency = 0.15
	label.TextColor3 = Color3.fromRGB(232, 235, 243)
	label.Font = Enum.Font.GothamMedium
	label.TextSize = 14
	label.Text = "KT | Starting"
	label.Parent = gui
	gui.Parent = parent
end)

------------------------------------------------------------------------
-- http + webhook
------------------------------------------------------------------------
local req = (syn and syn.request) or (http and http.request) or http_request or request
KT.req = req

function KT.httpGet(url)
	local ok, body = pcall(function() return game:HttpGet(url) end)
	if ok and type(body) == "string" and #body > 0 then return body end
	if req then
		local ok2, res = pcall(req, { Url = url, Method = "GET" })
		if ok2 and res and res.Body and (res.StatusCode or 200) < 400 then return res.Body end
	end
	return nil
end

local wh = { last = 0, queue = {}, levelSent = 0 }
local function whEnabled(event)
	local W = CFG.Webhook
	if not (W.Enabled and W.Url ~= "" and req) then return false end
	for _, e in ipairs(W.Events) do if e == event then return true end end
	return false
end

function KT.notify(event, title, body)
	KT.log("notify", event, title)
	if not whEnabled(event) then return end
	wh.queue[#wh.queue + 1] = { title = title, body = body or "", t = os.time() }
	if #wh.queue > 20 then table.remove(wh.queue, 1) end
end

task.spawn(function()
	while KT.running() do
		task.wait(2)
		local item = table.remove(wh.queue, 1)
		if item and os.clock() - wh.last > 2 then
			wh.last = os.clock()
			pcall(function()
				req({
					Url = CFG.Webhook.Url,
					Method = "POST",
					Headers = { ["Content-Type"] = "application/json" },
					Body = HttpService:JSONEncode({
						username = "Kaitun Lite",
						embeds = { {
							title = item.title,
							description = item.body,
							footer = { text = player.Name .. " | Lv " .. KT.level() .. " | " .. KT.status },
							color = 3447003,
						} },
					}),
				})
			end)
		end
	end
end)

------------------------------------------------------------------------
-- data loader: remote (Source) -> last-good cache -> embedded copy
------------------------------------------------------------------------
KT.data = {}
local DATA_FILES = { "codes", "fruits", "quests", "abilities", "gates" }

function KT.loadData()
	for _, name in ipairs(DATA_FILES) do
		local cacheFile = "kaitun_lite_" .. name .. ".json"
		local decoded, from
		if CFG.Source ~= "" then
			local body = KT.httpGet(CFG.Source .. "data/" .. name .. ".json")
			if body then
				local ok, d = pcall(function() return HttpService:JSONDecode(body) end)
				if ok and type(d) == "table" then
					decoded, from = d, "remote"
					pcall(function() writefile(cacheFile, body) end)
				end
			end
		end
		if not decoded and isfile and readfile then
			local okf, body = pcall(function() return isfile(cacheFile) and readfile(cacheFile) end)
			if okf and body then
				local ok, d = pcall(function() return HttpService:JSONDecode(body) end)
				if ok and type(d) == "table" then decoded, from = d, "cache" end
			end
		end
		if not decoded then
			local ok, d = pcall(function() return HttpService:JSONDecode(KT.embedded[name]) end)
			if ok then decoded, from = d, "embedded" end
		end
		KT.data[name] = decoded
		KT.log("data", name, "from", tostring(from))
	end
end

-- tiny per-account persistence (what we already did), via writefile
local stateFile = "kaitun_lite_state_" .. player.Name .. ".json"
KT.state = {}
pcall(function()
	if isfile and readfile and isfile(stateFile) then
		KT.state = HttpService:JSONDecode(readfile(stateFile))
	end
end)
function KT.saveState()
	pcall(function() writefile(stateFile, HttpService:JSONEncode(KT.state)) end)
end
