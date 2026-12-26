# Kaitun Lite changelog

## 0.3.0-lite  (first Lite build, NOT yet run in game)
+ Config-first loader (`loader.lua`): config on top, loadstring below, hosted on your own repo
+ Remote data files (`data/*.json`) with last-good cache and an embedded offline copy
+ Auto redeem 2x EXP codes at Lv 20+ in Sea 1-2 (codes.json editable on your host; stat-reset codes never used)
+ Team select (GUI button click), anti-AFK, auto rejoin, low-resource mode, FPS lock/boost
+ Auto stat points (weights in config)
+ Auto buy abilities: Air Jump, Aura, Flash Step, Instinct V1 (when Beli allows)
+ Fruit module: Buy targets from dealer stock, Eat by priority (backpack or storage), store the rest
+ Fruit names validated against the 42 current names; unknown names print the valid list
+ Level farm Sea 1-3 from quest table, nearest-NPC fallback when a quest giver moved
+ Sea gate detection at Lv 700 / 1500: alert + probes the travel remote every 60s
+ Discord webhook (levelup, goal, stuck, error, disconnect, gate, fruit)
+ `dump_lite.lua`: dumps spawns/NPCs/dealer stock/inventory/version label from the live game
- Left out of Lite: Hop, Raids, Mastery, Race V2/V3, weapons (Saber/Yama/Tushita/CDK/Skull Guitar), Godhuman chain, Island Secrets, Buddha
- Never included: fast-attack validator tampering, DoubleDamage/FastTween, flag evasion, Xenon loader/code
~ Sea 1 quest data is stale (Update 30 rework); Sea 3 data stops at Lv 1899
