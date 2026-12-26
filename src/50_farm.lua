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
