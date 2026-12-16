
local Cooldown = {}

local activeCooldowns = {}

function Cooldown.Start(key, duration)
	assert(key ~= nil, "Key is required")
	assert(type(duration) == "number" and duration >= 0, "Invalid duration")

	activeCooldowns[key] = os.clock() + duration
end

function Cooldown.IsActive(key)
	local expiration = activeCooldowns[key]

	if not expiration then
		return false
	end

	if os.clock() >= expiration then
		activeCooldowns[key] = nil
		return false
	end

	return true
end

function Cooldown.GetRemaining(key)
	if not Cooldown.IsActive(key) then
		return 0
	end

	return math.max(0, activeCooldowns[key] - os.clock())
end

function Cooldown.Reset(key)
	activeCooldowns[key] = nil
end

function Cooldown.Clear()
	table.clear(activeCooldowns)
end

return Cooldown
