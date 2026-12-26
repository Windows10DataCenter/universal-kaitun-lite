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
