
local NumberFormatter = require(script.Parent.NumberFormatter)
local Cooldown = require(script.Parent.Cooldown)
local PlayerDataUtils = require(script.Parent.PlayerDataUtils)

-- Number formatter
print(NumberFormatter.Format(1500000))
-- Output: 1.5M

-- Cooldown system
Cooldown.Start("Attack", 5)

if Cooldown.IsActive("Attack") then
	print("Please wait before attacking again!")
end

-- Player data utilities
local playerData = PlayerDataUtils.CreateDefaultData()

PlayerDataUtils.AddCoins(playerData, 500)
PlayerDataUtils.AddXP(playerData, 100)

print("Coins:", playerData.Coins)
print("XP:", playerData.XP)
