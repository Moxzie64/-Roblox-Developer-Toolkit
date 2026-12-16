# Roblox Developer Toolkit

A collection of reusable Roblox Lua modules designed to make game development easier.

## Features

- **NumberFormatter:** Converts large numbers into readable formats (1K, 1M, 1B).
- **Cooldown:** Provides reusable cooldown management.
- **PlayerDataUtils:** Helps manage basic player data, coins, XP, and inventory.

## Installation

1. Download or clone this repository.
2. Open Roblox Studio.
3. Create a Folder in ReplicatedStorage named `DeveloperToolkit`.
4. Add the Lua modules as ModuleScripts.
5. Copy each module's code into its matching ModuleScript.

## Usage

Example:

```lua
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Toolkit = ReplicatedStorage:WaitForChild("DeveloperToolkit")

local NumberFormatter = require(Toolkit.NumberFormatter)

print(NumberFormatter.Format(1500000))
-- Output: 1.5M
```

## Project Structure

```text
Roblox-Developer-Toolkit/
├── NumberFormatter.lua
├── Cooldown.lua
├── PlayerDataUtils.lua
├── examples/
├── README.md
└── LICENSE
```

## Contributing

Suggestions, bug reports, and improvements are welcome!

## License

This project is licensed under the MIT License.

## Testing

All four modules have been tested in Roblox Studio.

- NumberFormatter: Passed
- Cooldown: Passed
- PlayerDataUtils: Passed
- PlayerDataUtils Reset: Passed

- ## Test Results

All three modules successfully tested in Roblox Studio.

![Roblox Studio Test Results](roblox-studio-tests.webp)
