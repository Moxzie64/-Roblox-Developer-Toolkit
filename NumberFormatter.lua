
local NumberFormatter = {}

local suffixes = {
	{1e12, "T"},
	{1e9, "B"},
	{1e6, "M"},
	{1e3, "K"}
}

function NumberFormatter.Format(number)
	assert(type(number) == "number", "Expected a number")

	local absNumber = math.abs(number)

	for _, suffix in ipairs(suffixes) do
		if absNumber >= suffix[1] then
			local result = number / suffix[1]
			return string.format("%.1f%s", result, suffix[2])
		end
	end

	return tostring(number)
end

return NumberFormatter
