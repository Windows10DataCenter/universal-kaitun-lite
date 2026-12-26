-- Kaitun Lite 0.3.0-lite (built by build.py; edit src/*.lua, not this file)
local KT = {}
KT.version = "0.3.0-lite"
KT.embedded = {}
KT.embedded.abilities = [==[{"_meta":{"status":"needs_verification","note":"Costs from Lite reference. Remote args confirmed from Xenon: BuyHaki Geppo/Soru/Buso, KenTalk Buy."},"abilities":[{"id":"Geppo","display":"Air Jump","cost":10000,"call":["BuyHaki","Geppo"]},{"id":"Buso","display":"Aura","cost":25000,"call":["BuyHaki","Buso"]},{"id":"Soru","display":"Flash Step","cost":100000,"call":["BuyHaki","Soru"]},{"id":"Ken","display":"Instinct V1","cost":750000,"call":["KenTalk","Buy"],"minLevel":300,"requires":"Saber puzzle completed (manual in Lite)"}]}]==]
KT.embedded.codes = [==[{"_meta":{"updated":"2026-12-26","trust":"low - community trackers; unknown/expired codes just fail silently","note":"Edit this file on your host to push new codes to everyone without re-sharing the script."},"exp2x":[{"code":"SUB2GAMERROBOT_EXP1","minutes":30},{"code":"EASTEREXP","minutes":20},{"code":"SUB2CAPTAINMAUI","minutes":20},{"code":"Enyu_is_Pro","minutes":20},{"code":"Starcodeheo","minutes":20},{"code":"Sub2Fer999","minutes":20},{"code":"Magicbus","minutes":20},{"code":"JCWK","minutes":20},{"code":"kittgaming","minutes":20},{"code":"Bluxxy","minutes":20},{"code":"Axiore","minutes":20},{"code":"Sub2Daigrock","minutes":20},{"code":"Sub2NoobMaster123","minutes":20},{"code":"StrawHatMaine","minutes":20},{"code":"TantaiGaming","minutes":20},{"code":"TheGreatAce","minutes":20},{"code":"Sub2OfficialNoobie","minutes":20}],"statReset":["KITT_RESET","SUB2GAMERROBOT_RESET1","Sub2UncleKizaru"],"joke":["Bignews","fudd10_v2","Fudd10","CHANDLER"],"disputed":["LIGHTNINGABUSE","1LOSTADMIN"],"redeemAtLevel":20,"burnInSeas":[1,2]}]==]
KT.embedded.fruits = [==[{"_meta":{"source":"Universal Kaitun Lite reference (Update 31, verified 2026-12-26 by user+Gemini)","status":"needs_verification","note":"Prices are display data. 'internal' = the game's own Name from GetFruits/getInventoryFruits (format 'X-X' in Xenon). Fill it from dump_lite.lua if the game's internal names differ from display names (e.g. after renames). Config accepts display names only."},"fruits":[{"name":"Rocket","type":"Natural","rarity":"Common","beli":5000,"robux":50,"internal":null},{"name":"Spin","type":"Natural","rarity":"Common","beli":7500,"robux":75,"internal":null},{"name":"Blade","type":"Natural","rarity":"Common","beli":30000,"robux":100,"internal":null},{"name":"Spring","type":"Natural","rarity":"Common","beli":60000,"robux":180,"internal":null},{"name":"Bomb","type":"Natural","rarity":"Common","beli":80000,"robux":220,"internal":null},{"name":"Smoke","type":"Elemental","rarity":"Common","beli":100000,"robux":250,"internal":null},{"name":"Spike","type":"Natural","rarity":"Common","beli":180000,"robux":380,"internal":null},{"name":"Flame","type":"Elemental","rarity":"Uncommon","beli":250000,"robux":550,"internal":null},{"name":"Ice","type":"Elemental","rarity":"Uncommon","beli":350000,"robux":750,"internal":null},{"name":"Sand","type":"Elemental","rarity":"Uncommon","beli":420000,"robux":850,"internal":null},{"name":"Dark","type":"Elemental","rarity":"Uncommon","beli":500000,"robux":950,"internal":null},{"name":"Eagle","type":"Beast","rarity":"Uncommon","beli":550000,"robux":975,"internal":null},{"name":"Diamond","type":"Natural","rarity":"Uncommon","beli":600000,"robux":1000,"internal":null},{"name":"Light","type":"Elemental","rarity":"Rare","beli":650000,"robux":1100,"internal":null},{"name":"Rubber","type":"Natural","rarity":"Rare","beli":750000,"robux":1200,"internal":null},{"name":"Ghost","type":"Natural","rarity":"Rare","beli":940000,"robux":1275,"internal":null},{"name":"Magma","type":"Elemental","rarity":"Rare","beli":960000,"robux":1300,"internal":null},{"name":"Quake","type":"Natural","rarity":"Legendary","beli":1000000,"robux":1500,"internal":null},{"name":"Buddha","type":"Beast","rarity":"Legendary","beli":1200000,"robux":1650,"internal":null},{"name":"Love","type":"Natural","rarity":"Legendary","beli":1300000,"robux":1700,"internal":null},{"name":"Creation","type":"Natural","rarity":"Legendary","beli":1400000,"robux":1750,"internal":null},{"name":"Spider","type":"Natural","rarity":"Legendary","beli":1500000,"robux":1800,"internal":null},{"name":"Sound","type":"Natural","rarity":"Legendary","beli":1700000,"robux":1900,"internal":null},{"name":"Phoenix","type":"Beast","rarity":"Legendary","beli":1800000,"robux":2000,"internal":null},{"name":"Portal","type":"Natural","rarity":"Legendary","beli":1900000,"robux":2000,"internal":null},{"name":"Lightning","type":"Elemental","rarity":"Legendary","beli":2100000,"robux":2100,"internal":null},{"name":"Pain","type":"Natural","rarity":"Legendary","beli":2300000,"robux":2200,"internal":null},{"name":"Blizzard","type":"Elemental","rarity":"Legendary","beli":2400000,"robux":2250,"internal":null},{"name":"Gravity","type":"Natural","rarity":"Mythical","beli":2500000,"robux":2300,"internal":null},{"name":"Mammoth","type":"Beast","rarity":"Mythical","beli":2700000,"robux":2350,"internal":null},{"name":"T-Rex","type":"Beast","rarity":"Mythical","beli":2700000,"robux":2350,"internal":null},{"name":"Dough","type":"Elemental","rarity":"Mythical","beli":2800000,"robux":2400,"internal":null},{"name":"Shadow","type":"Natural","rarity":"Mythical","beli":2900000,"robux":2425,"internal":null},{"name":"Gas","type":"Elemental","rarity":"Mythical","beli":3200000,"robux":2500,"internal":null},{"name":"Spirit","type":"Natural","rarity":"Mythical","beli":3400000,"robux":2550,"internal":null},{"name":"Tiger","type":"Beast","rarity":"Mythical","beli":5000000,"robux":3000,"internal":null},{"name":"Yeti","type":"Beast","rarity":"Mythical","beli":5000000,"robux":3000,"internal":null},{"name":"Magnet","type":"Natural","rarity":"Mythical","beli":6000000,"robux":3500,"internal":null},{"name":"Venom","type":"Natural","rarity":"Mythical","beli":6000000,"robux":3500,"internal":null},{"name":"Kitsune","type":"Beast","rarity":"Mythical","beli":8000000,"robux":4000,"internal":null},{"name":"Control","type":"Natural","rarity":"Mythical","beli":9000000,"robux":4000,"internal":null},{"name":"Dragon","type":"Beast","rarity":"Mythical","beli":15000000,"robux":5000,"internal":null}]}]==]
KT.embedded.gates = [==[{"_meta":{"status":"needs_verification","note":"Lite does NOT automate gates. It detects the level cap, alerts, and probes the travel remotes."},"gates":[{"from":1,"to":2,"minLevel":700,"travelRemote":"TravelDressrosa","steps":["Reach Lv 700","Military Detective (Prison entrance) gives Key","Frozen Village cave: unlock brown door, defeat Ice Admiral","Experienced Captain (Middle Town docks) -> Second Sea"]},{"from":2,"to":3,"minLevel":1500,"travelRemote":"TravelZou","steps":["Bartilo quest (Lv 850+): 50 Swan Pirates, Jeremy, 8-button symbol puzzle","Trevor needs a Blox Fruit worth 1,000,000+ Beli","Defeat Don Swan","King Red Head cell: rip_indra to 50% HP","Mr. Captain (Green Zone docks) -> Third Sea"]}]}]==]
KT.embedded.quests = [==[{"_meta":{"source":"Xenon (about 2 years old) extracted by us; NOT re-verified against Update 31","seas":{"1":{"status":"stale","note":"Update 30 reworked Sea 1; positions/quest names likely changed. Nearest-NPC fallback is used."},"2":{"status":"needs_verification","note":"Kingdom of Rose..Forgotten Island, level cap of data 1449"},"3":{"status":"needs_verification","note":"data stops at level 1899; Update 31 data (1900-2800+) missing until dump is run"}},"placeToSea":{"2753915549":"1","4442272183":"2","7449423635":"3"}},"seas":{"1":[{"lv":1,"upto":9,"ms":"Bandit [Lv. 5]","quest":"BanditQuest1","qlv":1,"mon":"Bandit","q":[1060.9,16.5,1547.8],"m":[1038.6,41.3,1576.5]},{"lv":10,"upto":14,"ms":"Monkey [Lv. 14]","quest":"JungleQuest","qlv":1,"mon":"Monkey","q":[-1601.7,36.9,153.4],"m":[-1448.1,50.9,63.6]},{"lv":15,"upto":29,"ms":"Gorilla [Lv. 20]","quest":"JungleQuest","qlv":2,"mon":"Gorilla","q":[-1601.7,36.9,153.4],"m":[-1142.6,40.5,-515.4]},{"lv":30,"upto":39,"ms":"Pirate [Lv. 35]","quest":"BuggyQuest1","qlv":1,"mon":"Pirate","q":[-1140.2,4.8,3827.4],"m":[-1201.1,40.6,3857.6]},{"lv":40,"upto":59,"ms":"Brute [Lv. 45]","quest":"BuggyQuest1","qlv":2,"mon":"Brute","q":[-1140.2,4.8,3827.4],"m":[-1387.5,24.6,4101.0]},{"lv":60,"upto":74,"ms":"Desert Bandit [Lv. 60]","quest":"DesertQuest","qlv":1,"mon":"Desert Bandit","q":[896.5,6.4,4390.1],"m":[985.0,16.1,4417.9]},{"lv":75,"upto":89,"ms":"Desert Officer [Lv. 70]","quest":"DesertQuest","qlv":2,"mon":"Desert Officer","q":[896.5,6.4,4390.1],"m":[1547.2,14.5,4381.8]},{"lv":90,"upto":99,"ms":"Snow Bandit [Lv. 90]","quest":"SnowQuest","qlv":1,"mon":"Snow Bandit","q":[1386.8,87.3,-1298.4],"m":[1356.3,105.8,-1328.2]},{"lv":100,"upto":119,"ms":"Snowman [Lv. 100]","quest":"SnowQuest","qlv":2,"mon":"Snowman","q":[1386.8,87.3,-1298.4],"m":[1218.8,138.0,-1488.0]},{"lv":120,"upto":149,"ms":"Chief Petty Officer [Lv. 120]","quest":"MarineQuest2","qlv":1,"mon":"Chief Petty Officer","q":[-5035.5,28.7,4324.2],"m":[-4931.2,65.8,4121.8]},{"lv":150,"upto":174,"ms":"Sky Bandit [Lv. 150]","quest":"SkyQuest","qlv":1,"mon":"Sky Bandit","q":[-4842.1,717.7,-2623.0],"m":[-4955.6,365.5,-2908.2]},{"lv":175,"upto":249,"ms":"Dark Master [Lv. 175]","quest":"SkyQuest","qlv":2,"mon":"Dark Master","q":[-4842.1,717.7,-2623.0],"m":[-5148.2,439.0,-2333.0]},{"lv":250,"upto":274,"ms":"Toga Warrior [Lv. 250]","quest":"ColosseumQuest","qlv":1,"mon":"Toga Warrior","q":[-1577.8,7.4,-2984.5],"m":[-1872.5,49.1,-2913.8]},{"lv":275,"upto":299,"ms":"Gladiator [Lv. 275]","quest":"ColosseumQuest","qlv":2,"mon":"Gladiator","q":[-1577.8,7.4,-2984.5],"m":[-1521.4,81.2,-3066.3]},{"lv":300,"upto":329,"ms":"Military Soldier [Lv. 300]","quest":"MagmaQuest","qlv":1,"mon":"Military Soldier","q":[-5316.1,12.3,8517.0],"m":[-5369.0,61.2,8556.5]},{"lv":330,"upto":374,"ms":"Military Spy [Lv. 325]","quest":"MagmaQuest","qlv":2,"mon":"Military Spy","q":[-5316.1,12.3,8517.0],"m":[-5984.1,82.1,8753.3]},{"lv":375,"upto":399,"ms":"Fishman Warrior [Lv. 375]","quest":"FishmanQuest","qlv":1,"mon":"Fishman Warrior","q":[61122.7,18.5,1569.4],"m":[60844.1,98.5,1298.4]},{"lv":400,"upto":449,"ms":"Fishman Commando [Lv. 400]","quest":"FishmanQuest","qlv":2,"mon":"Fishman Commando","q":[61122.7,18.5,1569.4],"m":[61738.4,64.2,1433.8]},{"lv":450,"upto":474,"ms":"God's Guard [Lv. 450]","quest":"SkyExp1Quest","qlv":1,"mon":"God's Guard","q":[-4721.9,845.3,-1953.8],"m":[-4628.0,866.9,-1931.2]},{"lv":475,"upto":524,"ms":"Shanda [Lv. 475]","quest":"SkyExp1Quest","qlv":2,"mon":"Shanda","q":[-7863.2,5545.5,-378.4],"m":[-7685.1,5601.1,-441.4]},{"lv":525,"upto":549,"ms":"Royal Squad [Lv. 525]","quest":"SkyExp2Quest","qlv":1,"mon":"Royal Squad","q":[-7903.4,5636.0,-1410.9],"m":[-7654.3,5637.1,-1407.8]},{"lv":550,"upto":624,"ms":"Royal Soldier [Lv. 550]","quest":"SkyExp2Quest","qlv":2,"mon":"Royal Soldier","q":[-7903.4,5636.0,-1410.9],"m":[-7760.4,5679.9,-1884.8]},{"lv":625,"upto":649,"ms":"Galley Captain [Lv. 650]","quest":"FountainQuest","qlv":2,"mon":"Galley Captain","q":[5258.3,38.5,4050.0],"m":[5677.7,92.8,4966.6]}],"2":[{"lv":700,"upto":724,"ms":"Raider [Lv. 700]","quest":"Area1Quest","qlv":1,"mon":"Raider","q":[-427.7,73.0,1835.9],"m":[68.9,93.6,2429.7]},{"lv":725,"upto":774,"ms":"Mercenary [Lv. 725]","quest":"Area1Quest","qlv":2,"mon":"Mercenary","q":[-427.7,73.0,1835.9],"m":[-864.9,122.5,1453.2]},{"lv":775,"upto":799,"ms":"Swan Pirate [Lv. 775]","quest":"Area2Quest","qlv":1,"mon":"Swan Pirate","q":[635.6,73.1,917.8],"m":[1065.4,137.6,1324.4]},{"lv":800,"upto":874,"ms":"Factory Staff [Lv. 800]","quest":"Area2Quest","qlv":2,"mon":"Factory Staff","q":[635.6,73.1,917.8],"m":[533.2,128.5,355.6]},{"lv":875,"upto":899,"ms":"Marine Lieutenant [Lv. 875]","quest":"MarineQuest3","qlv":1,"mon":"Marine Lieutenant","q":[-2441.0,73.0,-3217.7],"m":[-2489.3,84.6,-3151.9]},{"lv":900,"upto":949,"ms":"Marine Captain [Lv. 900]","quest":"MarineQuest3","qlv":2,"mon":"Marine Captain","q":[-2441.0,73.0,-3217.7],"m":[-2335.2,79.8,-3245.9]},{"lv":950,"upto":974,"ms":"Zombie [Lv. 950]","quest":"ZombieQuest","qlv":1,"mon":"Zombie","q":[-5494.3,48.5,-794.6],"m":[-5536.5,101.1,-835.6]},{"lv":975,"upto":999,"ms":"Vampire [Lv. 975]","quest":"ZombieQuest","qlv":2,"mon":"Vampire","q":[-5494.3,48.5,-794.6],"m":[-5806.1,16.7,-1164.4]},{"lv":1000,"upto":1049,"ms":"Snow Trooper [Lv. 1000]","quest":"SnowMountainQuest","qlv":1,"mon":"Snow Trooper","q":[607.1,401.4,-5370.6],"m":[535.2,432.7,-5484.9]},{"lv":1050,"upto":1099,"ms":"Winter Warrior [Lv. 1050]","quest":"SnowMountainQuest","qlv":2,"mon":"Winter Warrior","q":[607.1,401.4,-5370.6],"m":[1234.4,457.0,-5174.1]},{"lv":1100,"upto":1124,"ms":"Lab Subordinate [Lv. 1100]","quest":"IceSideQuest","qlv":1,"mon":"Lab Subordinate","q":[-6061.8,15.9,-4902.0],"m":[-5720.6,63.3,-4784.6]},{"lv":1125,"upto":1174,"ms":"Horned Warrior [Lv. 1125]","quest":"IceSideQuest","qlv":2,"mon":"Horned Warrior","q":[-6061.8,15.9,-4902.0],"m":[-6292.8,91.2,-5502.6]},{"lv":1175,"upto":1199,"ms":"Magma Ninja [Lv. 1175]","quest":"FireSideQuest","qlv":1,"mon":"Magma Ninja","q":[-5429.0,16.0,-5298.0],"m":[-5461.8,130.4,-5836.5]},{"lv":1200,"upto":1249,"ms":"Lava Pirate [Lv. 1200]","quest":"FireSideQuest","qlv":2,"mon":"Lava Pirate","q":[-5429.0,16.0,-5298.0],"m":[-5251.2,55.2,-4774.4]},{"lv":1250,"upto":1274,"ms":"Ship Deckhand [Lv. 1250]","quest":"ShipQuest1","qlv":1,"mon":"Ship Deckhand","q":[1040.3,125.1,32911.0],"m":[921.1,126.0,33088.3]},{"lv":1275,"upto":1299,"ms":"Ship Engineer [Lv. 1275]","quest":"ShipQuest1","qlv":2,"mon":"Ship Engineer","q":[1040.3,125.1,32911.0],"m":[886.3,40.5,32800.8]},{"lv":1300,"upto":1324,"ms":"Ship Steward [Lv. 1300]","quest":"ShipQuest2","qlv":1,"mon":"Ship Steward","q":[971.4,125.1,33245.5],"m":[943.9,129.6,33444.4]},{"lv":1325,"upto":1349,"ms":"Ship Officer [Lv. 1325]","quest":"ShipQuest2","qlv":2,"mon":"Ship Officer","q":[971.4,125.1,33245.5],"m":[955.4,181.1,33331.9]},{"lv":1350,"upto":1374,"ms":"Arctic Warrior [Lv. 1350]","quest":"FrostQuest","qlv":1,"mon":"Arctic Warrior","q":[5668.1,28.2,-6484.6],"m":[5935.5,77.3,-6472.8]},{"lv":1375,"upto":1424,"ms":"Snow Lurker [Lv. 1375]","quest":"FrostQuest","qlv":2,"mon":"Snow Lurker","q":[5668.1,28.2,-6484.6],"m":[5628.5,57.6,-6618.3]},{"lv":1425,"upto":1449,"ms":"Water Fighter [Lv. 1450]","quest":"ForgottenQuest","qlv":2,"mon":"Water Fighter","q":[-3054.6,236.9,-10147.8],"m":[-3262.9,298.7,-10552.5]}],"3":[{"lv":1500,"upto":1524,"ms":"Pirate Millionaire [Lv. 1500]","quest":"PiratePortQuest","qlv":1,"mon":"Pirate Millionaire","q":[-289.6,43.8,5580.1],"m":[-435.7,189.7,5551.1]},{"lv":1525,"upto":1574,"ms":"Pistol Billionaire [Lv. 1525]","quest":"PiratePortQuest","qlv":2,"mon":"Pistol Billionaire","q":[-289.6,43.8,5580.1],"m":[-236.5,217.5,6006.1]},{"lv":1575,"upto":1599,"ms":"Dragon Crew Warrior [Lv. 1575]","quest":"AmazonQuest","qlv":1,"mon":"Dragon Crew Warrior","q":[5833.1,51.6,-1103.1],"m":[6302.0,104.8,-1082.6]},{"lv":1600,"upto":1624,"ms":"Dragon Crew Archer [Lv. 1600]","quest":"AmazonQuest","qlv":2,"mon":"Dragon Crew Archer","q":[5833.1,51.6,-1103.1],"m":[6831.1,441.8,446.6]},{"lv":1625,"upto":1649,"ms":"Female Islander [Lv. 1625]","quest":"AmazonQuest2","qlv":1,"mon":"Female Islander","q":[5446.9,601.6,749.5],"m":[5792.5,848.1,1084.2]},{"lv":1650,"upto":1699,"ms":"Giant Islander [Lv. 1650]","quest":"AmazonQuest2","qlv":2,"mon":"Giant Islander","q":[5446.9,601.6,749.5],"m":[5009.5,664.1,-41.0]},{"lv":1700,"upto":1724,"ms":"Marine Commodore [Lv. 1700]","quest":"MarineTreeIsland","qlv":1,"mon":"Marine Commodore","q":[2180.0,28.7,-6740.1],"m":[2198.0,128.7,-7109.5]},{"lv":1725,"upto":1774,"ms":"Marine Rear Admiral [Lv. 1725]","quest":"MarineTreeIsland","qlv":2,"mon":"Marine Rear Admiral","q":[2180.0,28.7,-6740.1],"m":[3294.3,385.4,-7048.6]},{"lv":1775,"upto":1799,"ms":"Fishman Raider [Lv. 1775]","quest":"DeepForestIsland3","qlv":1,"mon":"Fishman Raider","q":[-10582.8,331.8,-8757.7],"m":[-10553.3,521.4,-8176.9]},{"lv":1800,"upto":1824,"ms":"Fishman Captain [Lv. 1800]","quest":"DeepForestIsland3","qlv":2,"mon":"Fishman Captain","q":[-10583.1,331.8,-8759.5],"m":[-10789.4,427.2,-9131.4]},{"lv":1825,"upto":1849,"ms":"Forest Pirate [Lv. 1825]","quest":"DeepForestIsland","qlv":1,"mon":"Forest Pirate","q":[-13232.7,332.4,-7626.5],"m":[-13489.4,400.3,-7770.3]},{"lv":1850,"upto":1899,"ms":"Cake Guard [Lv. 2225]","quest":"CakeQuest1","qlv":2,"mon":"Cake Guards","q":[-2017.5,36.9,-12027.5],"m":[-1430.5,36.9,-12322.2]}]}}]==]

do -- 10_core.lua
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

end

do -- 20_safety_move.lua
-- safety (anti-afk, rejoin, performance) + movement + combat primitives
local player, RS = KT.player, KT.RS
local CFG, safe, log = KT.CFG, KT.safe, KT.log
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local VirtualUser = game:GetService("VirtualUser")
local TeleportService = game:GetService("TeleportService")

------------------------------------------------------------------------
-- safety
------------------------------------------------------------------------
function KT.setupSafety()
	player.Idled:Connect(function()
		pcall(function()
			VirtualUser:CaptureController()
			VirtualUser:ClickButton2(Vector2.new())
		end)
	end)

	pcall(function()
		local overlay = game:GetService("CoreGui"):WaitForChild("RobloxPromptGui", 10):WaitForChild("promptOverlay", 10)
		overlay.ChildAdded:Connect(function(c)
			if c.Name == "ErrorPrompt" and KT.running() then
				KT.notify("disconnect", "Disconnected", "Rejoining the same place.")
				KT.setStatus("Disconnected, rejoining")
				task.wait(3)
				TeleportService:Teleport(game.PlaceId, player)
			end
		end)
	end)

	local P = CFG.Performance
	if P.LowResource or P.WhiteScreen then
		pcall(function() RunService:Set3dRenderingEnabled(false) end)
	end
	if P.LowResource or P.LockFps then
		pcall(function() if setfpscap then setfpscap(P.FpsCap) end end)
	end
	if P.BoostFps then
		pcall(function()
			settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
			game:GetService("Lighting").GlobalShadows = false
		end)
	end
end

------------------------------------------------------------------------
-- movement: noclip + float + tween
------------------------------------------------------------------------
local floating = false
RunService.Stepped:Connect(function()
	if not KT.running() or not floating then return end
	local c = player.Character
	if not c then return end
	for _, p in ipairs(c:GetChildren()) do
		if p:IsA("BasePart") then p.CanCollide = false end
	end
end)

function KT.setFloat(on)
	floating = on
	local r = KT.hrp()
	if not r then return end
	local bv = r:FindFirstChild("KT_BV")
	if on and not bv then
		bv = Instance.new("BodyVelocity")
		bv.Name = "KT_BV"
		bv.Velocity = Vector3.zero
		bv.MaxForce = Vector3.new(1e9, 1e9, 1e9)
		bv.Parent = r
	elseif not on and bv then
		bv:Destroy()
	end
end

function KT.tweenTo(cf)
	local r = KT.hrp()
	if not r then return false end
	KT.setFloat(true)
	local dist = (r.Position - cf.Position).Magnitude
	if dist < 6 then r.CFrame = cf return true end
	local speed = CFG.TweenSpeed
	local t = TweenService:Create(r, TweenInfo.new(dist / speed, Enum.EasingStyle.Linear), { CFrame = cf })
	local done = false
	local conn = t.Completed:Connect(function() done = true end)
	t:Play()
	local deadline = os.clock() + dist / speed + 4
	while not done and KT.running() and KT.alive() and os.clock() < deadline do task.wait(0.1) end
	conn:Disconnect()
	if not done then t:Cancel() end
	return done
end

------------------------------------------------------------------------
-- combat primitives (plain tool activation; no remote/validator tampering)
------------------------------------------------------------------------
function KT.nearestMob(name)
	local folder = workspace:FindFirstChild("Enemies")
	local r = KT.hrp()
	if not folder or not r then return nil end
	local best, bd
	for _, m in ipairs(folder:GetChildren()) do
		if m.Name == name then
			local h = m:FindFirstChildOfClass("Humanoid")
			local mr = m:FindFirstChild("HumanoidRootPart")
			if h and mr and h.Health > 0 then
				local d = (mr.Position - r.Position).Magnitude
				if not bd or d < bd then best, bd = m, d end
			end
		end
	end
	return best
end

function KT.equipWeapon()
	local c, h = player.Character, KT.hum()
	if not c or not h then return nil end
	local cur = c:FindFirstChildOfClass("Tool")
	if cur and cur.ToolTip == CFG.Weapon then return cur end
	for _, t in ipairs(player.Backpack:GetChildren()) do
		if t:IsA("Tool") and t.ToolTip == CFG.Weapon then
			h:EquipTool(t)
			return t
		end
	end
	return cur
end

local function bring(target)
	local tr = target:FindFirstChild("HumanoidRootPart")
	local folder = workspace:FindFirstChild("Enemies")
	if not tr or not folder then return end
	pcall(function() sethiddenproperty(player, "SimulationRadius", math.huge) end)
	for _, m in ipairs(folder:GetChildren()) do
		if m ~= target and m.Name == target.Name then
			local mr = m:FindFirstChild("HumanoidRootPart")
			local mh = m:FindFirstChildOfClass("Humanoid")
			if mr and mh and mh.Health > 0 and (mr.Position - tr.Position).Magnitude < 250 then
				mr.CFrame = tr.CFrame
				mr.CanCollide = false
			end
		end
	end
end

-- keepGoing(): extra stop condition (quest lost, etc.)
function KT.killMob(mob, keepGoing)
	local mr = mob:FindFirstChild("HumanoidRootPart")
	local mh = mob:FindFirstChildOfClass("Humanoid")
	if not mr or not mh then return end
	KT.setStatus(("Killing %s  Lv %d"):format(mob.Name, KT.level()))
	local t0 = os.clock()
	while KT.running() and KT.alive() and mh.Health > 0 and mob.Parent and (not keepGoing or keepGoing()) and os.clock() - t0 < 60 do
		local r = KT.hrp()
		if KT.pauseCombat then
			task.wait(0.3) -- a background task (eating a fruit) is using the tool slot
		else
			if CFG.BringMobs then bring(mob) end
			r.CFrame = mr.CFrame * CFrame.new(0, CFG.HoverHeight, 0) * CFrame.Angles(math.rad(-90), 0, 0)
			local tool = KT.equipWeapon()
			if tool then pcall(function() tool:Activate() end) end
			pcall(function()
				VirtualUser:Button1Down(Vector2.new(1280, 672))
				VirtualUser:Button1Up(Vector2.new(1280, 672))
			end)
			task.wait(0.12)
		end
	end
end

end

do -- 30_tasks.lua
-- team, stats, codes, abilities (background tasks; remotes only, no movement)
local player, RS = KT.player, KT.RS
local CFG, safe, log, remote = KT.CFG, KT.safe, KT.log, KT.remote

------------------------------------------------------------------------
-- TEAM (GUI button click confirmed from Xenon; SetTeam remote is only a fallback)
------------------------------------------------------------------------
function KT.chooseTeam()
	if player.Neutral == false then return end
	KT.setStatus("Choosing team: " .. CFG.Team)
	local t0 = os.clock()
	repeat
		task.wait(1)
		pcall(function()
			local ct = player.PlayerGui.Main:FindFirstChild("ChooseTeam")
			if ct and ct.Visible then
				local box = ct.Container[CFG.Team == "Marines" and "Marines" or "Pirates"]
				local btn = box.Frame.ViewportFrame.TextButton
				for _, c in ipairs(getconnections(btn.MouseButton1Click)) do c.Function() end
			end
		end)
		if os.clock() - t0 > 15 and player.Neutral ~= false then remote("SetTeam", CFG.Team) end
	until player.Neutral == false or not KT.running() or os.clock() - t0 > 60
end

------------------------------------------------------------------------
-- STATS
------------------------------------------------------------------------
function KT.spendPoints()
	local pts = safe(function() return player.Data.Points.Value end, 0)
	if pts <= 0 then return end
	local total, first = 0, nil
	for stat, w in pairs(CFG.Stats) do total += w; first = first or stat end
	if total <= 0 then return end
	local left = pts
	for stat, w in pairs(CFG.Stats) do
		local n = math.floor(pts * w / total)
		if n > 0 then remote("AddPoint", stat, n); left -= n end
	end
	if left > 0 and first then remote("AddPoint", first, left) end
end

------------------------------------------------------------------------
-- REDEEM CODES (Remotes.Redeem confirmed from Xenon). Codes come from data/codes.json
-- so you can update them on your host. Stat-reset codes are NEVER redeemed.
------------------------------------------------------------------------
function KT.redeemCodes()
	local d = KT.data.codes
	if not d or not CFG.RedeemCodes then return end
	if KT.level() < (d.redeemAtLevel or 20) then return end
	local okSea = false
	for _, s in ipairs(d.burnInSeas or { 1, 2 }) do if s == KT.seaIndex then okSea = true end end
	if not okSea then return end
	local remoteObj = safe(function() return RS.Remotes.Redeem end)
	if not remoteObj then log("Remotes.Redeem missing") return end
	KT.state.redeemed = KT.state.redeemed or {}
	local n = 0
	for _, c in ipairs(d.exp2x or {}) do
		if not KT.running() then return end
		if not KT.state.redeemed[c.code] then
			local ok = pcall(function() remoteObj:InvokeServer(c.code) end)
			if ok then KT.state.redeemed[c.code] = true; n += 1 end
			task.wait(1.5)
		end
	end
	if n > 0 then
		KT.saveState()
		KT.notify("goal", "Codes redeemed", n .. " 2x EXP code(s) sent (expired ones fail silently).")
	end
end

------------------------------------------------------------------------
-- ABILITIES (BuyHaki Geppo/Soru/Buso and KenTalk Buy confirmed from Xenon)
-- Ownership is inferred from Beli dropping by ~cost; stored in the state file.
------------------------------------------------------------------------
local abilityNext = {}
function KT.buyAbilities()
	local d = KT.data.abilities
	if not d then return end
	KT.state.abilities = KT.state.abilities or {}
	for _, a in ipairs(d.abilities) do
		if CFG.BuyAbilities[a.id] and not KT.state.abilities[a.id]
			and KT.beli() >= a.cost and KT.level() >= (a.minLevel or 0)
			and os.clock() >= (abilityNext[a.id] or 0) then
			abilityNext[a.id] = os.clock() + 120
			local before = KT.beli()
			remote(unpack(a.call))
			task.wait(1.5)
			if before - KT.beli() >= a.cost * 0.9 then
				KT.state.abilities[a.id] = true
				KT.saveState()
				KT.notify("goal", "Bought " .. a.display, ("-%d Beli"):format(before - KT.beli()))
			else
				log("ability not bought (yet):", a.id, a.requires or "")
			end
		end
	end
end

end

do -- 40_fruits.lua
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

end

do -- 50_farm.lua
-- level farm (quest table from data/quests.json) + sea gate detection
local player, RS = KT.player, KT.RS
local CFG, safe, log, remote = KT.CFG, KT.safe, KT.log, KT.remote

local QUESTS, GATE
local active

local function v3(t) return Vector3.new(t[1], t[2], t[3]) end

function KT.prepareFarm()
	local d = KT.data.quests
	local seaKey = d and d._meta.placeToSea[tostring(game.PlaceId)]
	local raw = seaKey and d.seas[seaKey]
	if raw then
		QUESTS = {}
		for _, q in ipairs(raw) do
			QUESTS[#QUESTS + 1] = { lv = q.lv, upto = q.upto, mob = q.ms, title = q.mon, quest = q.quest, qlv = q.qlv, npc = v3(q.q), spot = v3(q.m) }
		end
		local m = d._meta.seas[seaKey]
		KT.log("quest data sea", seaKey, "status:", m.status, "-", m.note)
	end
	for _, g in ipairs(KT.data.gates and KT.data.gates.gates or {}) do
		if g.from == KT.seaIndex then GATE = g end
	end
end

local function questActive()
	return safe(function() return player.PlayerGui.Main.Quest.Visible end, false) == true
end
local function questIs(q)
	if not questActive() then return false end
	return safe(function()
		return string.find(player.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text, q.title, 1, true) ~= nil
	end, false)
end

local function pickQuest()
	if not QUESTS then return nil, "nodata", "No quest data for this place" end
	local lvl = KT.level()
	if GATE and lvl >= GATE.minLevel then return nil, "gate", "Level " .. lvl .. " reached: Sea " .. GATE.from .. " -> " .. GATE.to .. " gate" end
	local best
	for _, q in ipairs(QUESTS) do if q.lv <= lvl then best = q end end
	if not best then return nil, "nodata", "No quest for level " .. lvl end
	if lvl > best.upto and best == QUESTS[#QUESTS] and not GATE then
		return nil, "nodata", "End of quest data at level " .. lvl .. " (run dump_lite.lua to get newer data)"
	end
	return best
end

local function startQuest(q)
	KT.setStatus(("Going to quest giver (%s)"):format(q.quest))
	for attempt = 1, 3 do
		if not KT.running() or not KT.alive() then return false end
		KT.tweenTo(CFrame.new(q.npc + Vector3.new(0, 3, 0)))
		task.wait(0.4)
		remote("StartQuest", q.quest, q.qlv)
		task.wait(1)
		if questIs(q) then return true end
		log("quest did not start, attempt", attempt, q.quest, q.qlv)
	end
	-- NPC may have moved (Update 30 rebuilt Sea 1): try the nearest NPCs
	local folder = workspace:FindFirstChild("NPCs")
	if folder then
		local list = {}
		for _, n in ipairs(folder:GetChildren()) do
			local p = safe(function() return n:GetPivot().Position end)
			if p then list[#list + 1] = { n = n, p = p, d = (p - q.npc).Magnitude } end
		end
		table.sort(list, function(a, b) return a.d < b.d end)
		for i = 1, math.min(4, #list) do
			if not KT.running() or not KT.alive() then return false end
			KT.setStatus("Trying NPC " .. list[i].n.Name)
			KT.tweenTo(CFrame.new(list[i].p + Vector3.new(0, 3, 0)))
			task.wait(0.4)
			remote("StartQuest", q.quest, q.qlv)
			task.wait(1)
			if questIs(q) then
				log("quest giver for", q.quest, "is", list[i].n.Name, tostring(list[i].p))
				return true
			end
		end
	end
	return false
end

local alerted = {}
local nextProbe = 0
local function alertOnce(key, event, title, body)
	if alerted[key] then return end
	alerted[key] = true
	KT.notify(event, title, body)
end

function KT.farmStep()
	local q, kind, why = pickQuest()
	if not q then
		KT.setStatus(why)
		if kind == "gate" then
			alertOnce("gate" .. GATE.from, "gate", "Sea gate reached", table.concat(GATE.steps, "\n"))
			if os.clock() >= nextProbe then -- harmless if refused; works once the gate is done
				nextProbe = os.clock() + 60
				remote(GATE.travelRemote)
			end
		else
			alertOnce("nodata" .. KT.level() // 25, "stuck", "Out of quest data", why)
		end
		task.wait(5)
		return
	end

	if not active or active ~= q or not questIs(q) then
		if questActive() then remote("AbandonQuest") task.wait(0.5) end
		if not startQuest(q) then
			active = nil
			KT.setStatus("Quest failed to start, retrying")
			alertOnce("qfail" .. q.quest, "stuck", "Quest would not start", q.quest .. " lvl " .. q.qlv .. " (data may be outdated)")
			task.wait(3)
			return
		end
		active = q
	end

	local mob = KT.nearestMob(q.mob)
	if mob then
		KT.killMob(mob, function() return questIs(q) end)
	else
		KT.setStatus("Waiting for " .. q.mob .. " to spawn")
		KT.tweenTo(CFrame.new(q.spot + Vector3.new(0, 10, 0)))
		task.wait(1)
	end
end

end

do -- 90_main.lua
-- main: boot, self check, background tasks, farm loop
local player, RS = KT.player, KT.RS
local CFG, safe, log = KT.CFG, KT.safe, KT.log

local function selfCheck()
	local function chk(name, ok) log("check:", name, ok and "OK" or "MISSING") end
	chk("CommF_ remote", KT.CommF ~= nil)
	chk("Remotes.Redeem", safe(function() return RS.Remotes.Redeem end) ~= nil)
	chk("Quest data for this place", safe(function() return KT.data.quests.seas[tostring(KT.seaIndex)] end) ~= nil)
	chk("Team chosen", player.Neutral == false)
	chk("Data.Level", safe(function() return player.Data.Level.Value end) ~= nil)
	chk("Data.Points", safe(function() return player.Data.Points.Value end) ~= nil)
	chk("Data.Beli", safe(function() return player.Data.Beli.Value end) ~= nil)
	chk("Data.DevilFruit", safe(function() return player.Data.DevilFruit.Value end) ~= nil)
	chk("workspace.Enemies", workspace:FindFirstChild("Enemies") ~= nil)
	chk("PlayerGui.Main.Quest", safe(function() return player.PlayerGui.Main.Quest end) ~= nil)
	chk("writefile/readfile", writefile ~= nil and readfile ~= nil)
	chk("http request", KT.req ~= nil)
	-- game version label (path not verified: scan for text like v31.0.1)
	local ver
	pcall(function()
		for _, d in ipairs(player.PlayerGui:GetDescendants()) do
			if d:IsA("TextLabel") and d.Text:match("^v%d+%.%d+%.%d+") then ver = d.Text break end
		end
	end)
	log("game version label:", ver or "not found", "| place", game.PlaceId, "| level", KT.level(), "| team", tostring(player.Team))
end

local function loop(name, interval, fn)
	task.spawn(function()
		while KT.running() do
			local ok, err = pcall(fn)
			if not ok then warn("[KT] " .. name .. " error:", err) end
			task.wait(interval)
		end
	end)
end

local function main()
	KT.setStatus("Waiting for game")
	KT.CommF = safe(function() return RS:WaitForChild("Remotes", 30):WaitForChild("CommF_", 30) end)
	KT.loadData()
	KT.fruits.validate()
	KT.prepareFarm()
	local uc = KT.env.KaitunConfig
	if uc and type(uc.Stats) == "table" then CFG.Stats = uc.Stats end -- replace, do not merge
	KT.chooseTeam()
	repeat task.wait(0.5) until KT.alive() or not KT.running()
	safe(function() player:WaitForChild("Data", 30) end)
	selfCheck()
	KT.setupSafety()
	KT.notify("goal", "Kaitun Lite started", ("Sea %s, level %d"):format(tostring(KT.seaIndex), KT.level()))

	loop("stats", 20, KT.spendPoints)
	loop("codes", 90, KT.redeemCodes)
	loop("abilities", 30, KT.buyAbilities)
	loop("fruits", 12, KT.fruits.step)

	-- level-up webhook
	local lastReported = KT.level()
	loop("levelwatch", 20, function()
		local lv = KT.level()
		if lv - lastReported >= CFG.Webhook.LevelEvery then
			lastReported = lv
			KT.notify("levelup", "Level " .. lv, ("Beli %d | Fragments %d"):format(KT.beli(), KT.fragments()))
		end
	end)

	local errors = 0
	while KT.running() do
		if not KT.alive() then
			KT.setStatus("Dead, waiting to respawn")
			KT.setFloat(false)
			task.wait(3)
		else
			local ok, err = pcall(KT.farmStep)
			if not ok then
				errors += 1
				warn("[KT] error:", err)
				if errors == 5 then KT.notify("error", "Farm loop errors", tostring(err)) end
				task.wait(math.min(errors, 10))
			else
				errors = 0
			end
		end
		task.wait()
	end
	KT.setFloat(false)
	pcall(function() game:GetService("RunService"):Set3dRenderingEnabled(true) end)
	KT.setStatus("Stopped")
end

task.spawn(main)

end
