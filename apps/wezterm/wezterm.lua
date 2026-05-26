local wezterm = require 'wezterm'
local config = wezterm.config_builder()

-- gnome-prism color palette (mirrors apps/tilix/gnome-prism.json)
config.colors = {
  foreground = '#BDA7F0',
  background = '#000000',
  ansi = {
    '#000000', -- black
    '#FF7447', -- red
    '#7EC9A0', -- green
    '#FFCC66', -- yellow
    '#A8C4FF', -- blue
    '#BDA7F0', -- magenta
    '#89DDFF', -- cyan
    '#E3D9FF', -- white
  },
  brights = {
    '#555555', -- bright black
    '#FF8F6B', -- bright red
    '#A0DBB8', -- bright green
    '#FFD999', -- bright yellow
    '#C0D4FF', -- bright blue
    '#CAB8F5', -- bright magenta
    '#B0E8FF', -- bright cyan
    '#F5F0FF', -- bright white
  },
  tab_bar = {
    background = '#000000',
    active_tab = {
      bg_color = '#1a1a2e',
      fg_color = '#BDA7F0',
    },
    inactive_tab = {
      bg_color = '#000000',
      fg_color = '#555555',
    },
    inactive_tab_hover = {
      bg_color = '#111122',
      fg_color = '#BDA7F0',
    },
    new_tab = {
      bg_color = '#000000',
      fg_color = '#555555',
    },
    new_tab_hover = {
      bg_color = '#111122',
      fg_color = '#BDA7F0',
    },
  },
}

-- Match Tilix system font (Ubuntu Sans Mono 13pt)
config.font = wezterm.font('Ubuntu Sans Mono')
config.font_size = 13.0

-- XWayland DPI: tell WezTerm the display is 96 DPI so font sizes match
-- what Tilix renders (Tilix uses GTK/Cairo which defaults to 96 DPI on X11)
config.dpi = 96.0

-- Disable native Wayland: WezTerm 20240203 crashes on Wayland with scale_factor=2
-- (odd-height buffer rejected by compositor); XWayland works fine.
config.enable_wayland = false

-- Match Tilix background-transparency-percent=11 → 89% opaque
config.window_background_opacity = 0.89

-- Remove default padding so text starts at the edge like Tilix
config.window_padding = {
  left = 2,
  right = 2,
  top = 2,
  bottom = 2,
}

-- Scrollbar (Tilix: show-scrollbar=true)
config.enable_scroll_bar = true

-- Tab bar at top, retro style to match Tilix's simple tab look
config.use_fancy_tab_bar = false
config.tab_bar_at_bottom = false
config.hide_tab_bar_if_only_one_tab = false

-- Tab title: "{index}: {cwd}" matching Tilix's "${id}: ${directory}"
-- current_working_dir is a WezTerm Url object (not a plain table/string)
wezterm.on('format-tab-title', function(tab)
  local url = tab.active_pane.current_working_dir
  local cwd
  if url then
    cwd = url.file_path or tostring(url)
    cwd = cwd:gsub('/$', '')
    local home = os.getenv('HOME') or ''
    if home ~= '' then
      cwd = cwd:gsub('^' .. home, '~')
    end
  else
    cwd = tab.active_pane.title or '?'
  end
  return (tab.tab_index + 1) .. ': ' .. cwd
end)

-- Window title: "WezTerm: user@hostname" matching Tilix's "${appName}: zach@compy386"
wezterm.on('format-window-title', function()
  local user = os.getenv('USER') or os.getenv('LOGNAME') or ''
  return 'WezTerm: ' .. user .. '@' .. wezterm.hostname()
end)

-- Keybindings matching Tilix customizations
config.keys = {
  { key = 'c', mods = 'CTRL|SHIFT', action = wezterm.action.CopyTo 'Clipboard' },
  { key = 'v', mods = 'CTRL|SHIFT', action = wezterm.action.PasteFrom 'Clipboard' },
  { key = 'f', mods = 'CTRL|SHIFT', action = wezterm.action.Search { CaseInSensitiveString = '' } },
  { key = 'n', mods = 'CTRL|SHIFT', action = wezterm.action.SpawnWindow },
}

-- Large scrollback (Tilix: scrollback-unlimited=true)
config.scrollback_lines = 100000

return config
