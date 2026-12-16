
local PlayerDataUtils = {}

function PlayerDataUtils.CreateDefaultData()
    return {
        Coins = 0,
        Level = 1,
        XP = 0,
        Inventory = {}
    }
end

function PlayerDataUtils.AddCoins(data, amount)
    assert(type(data) == "table", "Data must be a table")
    assert(type(amount) == "number", "Amount must be a number")

    data.Coins = (data.Coins or 0) + amount
    return data.Coins
end

function PlayerDataUtils.AddXP(data, amount)
    assert(type(data) == "table", "Data must be a table")
    assert(type(amount) == "number", "Amount must be a number")

    data.XP = (data.XP or 0) + amount
    return data.XP
end

function PlayerDataUtils.Reset(data)
    assert(type(data) == "table", "Data must be a table")

    local defaults = PlayerDataUtils.CreateDefaultData()

    for key in pairs(data) do
        data[key] = nil
    end

    for key, value in pairs(defaults) do
        data[key] = value
    end

    return data
end

return PlayerDataUtils
