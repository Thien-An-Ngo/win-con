local wezterm = require 'wezterm'
local config  = wezterm.config_builder()

-- Glass
config.window_background_opacity = 0.2
config.win32_system_backdrop      = 'Acrylic'
config.window_decorations         = 'TITLE | RESIZE'
config.window_padding             = {
    left = 16, right = 16, top = 12, bottom = 8
}

config.default_domain = 'WSL:DDEV'
config.unix_domains = {}

-- Colors
config.colors = {
    background   = '#191724',
    foreground   = '#f0eeff',
    cursor_bg    = '#eb6f92',
    cursor_fg    = '#191724',
    cursor_border = '#eb6f92',
    selection_bg = '#2a273f',
    selection_fg = '#e0def4',
    ansi    = { '#26233a', '#eb6f92', '#9ccfd8', '#f6c177',
                '#31748f', '#c4a7e7', '#ebbcba', '#e0def4' },
    brights = { '#403d52', '#eb6f92', '#9ccfd8', '#f6c177',
                '#31748f', '#c4a7e7', '#ebbcba', '#e0def4' },
}

config.keys = {
  {
    key = 'v',
    mods = 'CTRL|SHIFT',
    action = wezterm.action.PasteFrom 'Clipboard',
  },
}

-- Font
config.font              = wezterm.font('Monaspace Neon NF SemiBold')
config.font_size         = 12.0
config.line_height       = 1.2
config.harfbuzz_features = { 'calt=1', 'clig=1', 'liga=1' }

-- Chrome
config.enable_tab_bar       = false
config.default_cursor_style = 'BlinkingBar'
config.cursor_blink_rate    = 500
config.scrollback_lines     = 10000
config.initial_cols         = 120
config.initial_rows         = 32


return config