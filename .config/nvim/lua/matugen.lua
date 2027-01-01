local M = {}

function M.setup()
  require("base16-colorscheme").setup({
    -- Background tones
    base00 = "#161a1c", -- Default Background
    base01 = "#242a2e", -- Lighter Background (status bars)
    base02 = "#2d3439", -- Selection Background
    base03 = "#5e6b6e", -- Comments, Invisibles
    -- Foreground tones
    base04 = "#afb5b6", -- Dark Foreground (status bars)
    base05 = "#f2f3f3", -- Default Foreground
    base06 = "#f2f3f3", -- Light Foreground
    base07 = "#f2f3f3", -- Lightest Foreground
    -- Accent colors
    base08 = "#fd4663", -- Variables, XML Tags, Errors
    base09 = "#e88264", -- Integers, Constants
    base0A = "#5c80d6", -- Classes, Search Background
    base0B = "#e5c780", -- Strings, Diff Inserted
    base0C = "#cadf87", -- Regex, Escape Chars
    base0D = "#7e66cc", -- Functions, Methods
    base0E = "#67c7e4", -- Keywords, Storage
    base0F = "#8f0118", -- Deprecated, Embedded Tags
  })
end
--[[
primary: #67c7e4
on_primary: #182225
primary_container: #146b85
on_primary_container: #e2e7e9
primary_fixed: #bee7f4
primary_fixed_dim: #93d7ec
on_primary_fixed: #21292c
on_primary_fixed_variant: #2b373b

secondary: #5c80d6
on_secondary: #131d20
secondary_container: #162f6a
on_secondary_container: #e2e4e9
secondary_fixed: #becef4
secondary_fixed_dim: #96aee9
on_secondary_fixed: #21242c
on_secondary_fixed_variant: #2b303b

tertiary: #7e66cc
on_tertiary: #010609
tertiary_container: #2c1b64
on_tertiary_container: #e4e2e9
tertiary_fixed: #cbbef4
tertiary_fixed_dim: #a996e9
on_tertiary_fixed: #23212c
on_tertiary_fixed_variant: #2f2b3b

error: #fd4663
on_error: #182225
error_container: #8f0118
on_error_container: #fecdd4

surface: #1b1f22
on_surface: #f2f3f3
surface_variant: #242a2e
on_surface_variant: #afb5b6
surface_dim: #121517
surface_bright: #363f45
surface_container_lowest: #0d1011
surface_container_low: #1f2528
surface_container: #242a2e
surface_container_high: #2d3439
surface_container_highest: #363f45

outline: #5e6b6e
outline_variant: #5c6c71
shadow: #000000
scrim: #000000

inverse_surface: #e3e7e8
inverse_on_surface: #242728
inverse_primary: #338199

background: #1b1f22
on_background: #f2f3f3

hued: #e4cf67
invert: #98381b
invert: #a37f29
invert: #819933
--]]
-- Register a signal handler for SIGUSR1 (matugen updates)
local signal = vim.uv.new_signal()
signal:start(
  "sigusr1",
  vim.schedule_wrap(function()
    package.loaded["matugen"] = nil
    require("matugen").setup()
  end)
)

return M
