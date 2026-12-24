local wezterm = require("wezterm")

local config = wezterm.config_builder()

config.color_scheme = "Catppuccin Mocha"

config.font_size = 12
config.font = wezterm.font_with_fallback({ "JetBrainsMono Nerd Font", "FiraCode Nerd Font" })

config.keys = {
    -- Opt+Left/Right: word navigation (works locally and over SSH)
    { key = "LeftArrow", mods = "OPT", action = wezterm.action.SendString("\x1bb") },
    { key = "RightArrow", mods = "OPT", action = wezterm.action.SendString("\x1bf") },
    -- Cmd+Left/Right: beginning/end of line
    { key = "LeftArrow", mods = "CMD", action = wezterm.action.SendKey({ key = "Home" }) },
    { key = "RightArrow", mods = "CMD", action = wezterm.action.SendKey({ key = "End" }) },
    -- Cmd+Backspace: delete to beginning of line
    { key = "Backspace", mods = "CMD", action = wezterm.action.SendString("\x15") },
}

local windows = require("windows")
windows.apply_to_config(config)

return config
