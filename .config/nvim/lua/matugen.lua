local M = {}

function M.setup()
  require("base16-colorscheme").setup({
    -- Background tones
    base00 = "#1e1816", -- Default Background
    base01 = "#2f2622", -- Lighter Background (status bars)
    base02 = "#3b302b", -- Selection Background
    base03 = "#726762", -- Comments, Invisibles
    -- Foreground tones
    base04 = "#b6b1af", -- Dark Foreground (status bars)
    base05 = "#f3f2f2", -- Default Foreground
    base06 = "#f3f2f2", -- Light Foreground
    base07 = "#f3f2f2", -- Lightest Foreground
    -- Accent colors
    base08 = "#fd4663", -- Variables, XML Tags, Errors
    base09 = "#64c2e8", -- Integers, Constants
    base0A = "#d6be5c", -- Classes, Search Background
    base0B = "#8094e5", -- Strings, Diff Inserted
    base0C = "#9f87df", -- Regex, Escape Chars
    base0D = "#afcc66", -- Functions, Methods
    base0E = "#e48b67", -- Keywords, Storage
    base0F = "#8f0118", -- Deprecated, Embedded Tags
  })
end
--[[
primary: #e48b67
on_primary: #251c18
primary_container: #853414
on_primary_container: #eae4e1
primary_fixed: #f4cdbe
primary_fixed_dim: #ecac93
on_primary_fixed: #2c2421
on_primary_fixed_variant: #3b302b

secondary: #d6be5c
on_secondary: #251c18
secondary_container: #6a5916
on_secondary_container: #eae8e1
secondary_fixed: #f4e9be
secondary_fixed_dim: #e9d896
on_secondary_fixed: #2c2a21
on_secondary_fixed_variant: #3b382b

tertiary: #afcc66
on_tertiary: #251c18
tertiary_container: #50641b
on_tertiary_container: #e7eae1
tertiary_fixed: #e4f4be
tertiary_fixed_dim: #d1e996
on_tertiary_fixed: #292c21
on_tertiary_fixed_variant: #363b2b

error: #fd4663
on_error: #251c18
error_container: #8f0118
on_error_container: #fecdd4

surface: #241d1a
on_surface: #f3f2f2
surface_variant: #2f2622
on_surface_variant: #b6b1af
surface_dim: #181311
surface_bright: #473933
surface_container_lowest: #120e0d
surface_container_low: #29211e
surface_container: #2f2622
surface_container_high: #3b302b
surface_container_highest: #473933

outline: #726762
outline_variant: #74665f
shadow: #000000
scrim: #000000

inverse_surface: #e8e5e3
inverse_on_surface: #282524
inverse_primary: #995033

background: #241d1a
on_background: #f3f2f2

hued: #e4cf67
invert: #1b7498
invert: #2941a3
invert: #503399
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
