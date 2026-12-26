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
