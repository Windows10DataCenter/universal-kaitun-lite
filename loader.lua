-- Kaitun Lite loader: config on top, loadstring below. This is the file users run.
-- 1) Put this repo on GitHub. 2) Replace YOU/REPO below (two places). 3) Run in Delta (or autoexec).

getgenv().KaitunConfig = {
	Team = "Pirates",              -- "Pirates" or "Marines"
	Weapon = "Melee",              -- Melee / Sword / Gun / Blox Fruit
	TweenSpeed = 280,
	Stats = { Melee = 1 },         -- e.g. { Melee = 2, Defense = 1 }

	RedeemCodes = true,            -- codes come from data/codes.json on your host
	BuyAbilities = { Geppo = true, Buso = true, Soru = true, Ken = true },

	Fruits = {                     -- CURRENT in-game names only, e.g. "Tiger" (not the old name)
		Buy = { Enabled = false, Targets = { "Dragon", "Kitsune", "Dough" }, MaxPrice = 15000000, KeepBeli = 1000000 },
		Eat = { Enabled = false, FromStorage = true, Targets = { "Dragon", "Kitsune", "Dough" } }, -- first = best
		StoreOthers = true,
	},

	Performance = { LowResource = true, WhiteScreen = false, FpsCap = 20, LockFps = false, BoostFps = true },

	Webhook = {                    -- recommended. The URL stays here on your device, never in hosted code
		Enabled = false,
		Url = "",
		Events = { "levelup", "goal", "stuck", "error", "disconnect", "gate", "fruit" },
		LevelEvery = 50,
	},

	Source = "https://raw.githubusercontent.com/Windows10DataCenter/universal-kaitun-lite/main/", -- where data/*.json is fetched from
	Debug = true,
}

loadstring(game:HttpGet("https://raw.githubusercontent.com/Windows10DataCenter/universal-kaitun-lite/main/dist/kaitun.lua"))()
