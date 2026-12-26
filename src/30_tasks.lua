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
