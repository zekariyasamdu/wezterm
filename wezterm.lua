-- These are the basic's for using wezterm.
-- Mux is the mutliplexes for windows etc inside of the terminal
-- Action is to perform actions on the terminal
local wezterm = require 'wezterm'
local mux = wezterm.mux
local act = wezterm.action

-- These are vars to put things in later (i dont use em all yet)
local config = {}
local keys = {}
local mouse_bindings = {}
local launch_menu = {}

-- This is for newer wezterm vertions to use the config builder 
if wezterm.config_builder then
  config = wezterm.config_builder()
end

-- Default config settings
-- These are the default config settins needed to use Wezterm
-- Just add this and return config and that's all the basics you need

-- Color scheme, Wezterm has 100s of them you can see here:
-- https://wezfurlong.org/wezterm/colorschemes/index.html
-- This is my chosen font, we will get into installing fonts on windows later
config.font = wezterm.font('ComicShannsMono Nerd Font')
config.font_size = 12
config.launch_menu = launch_menu
-- makes my cursor blink 
config.default_cursor_style = 'BlinkingBar'
config.disable_default_key_bindings = true
-- this adds the ability to use ctrl+v to paste the system clipboard 
config.keys = {{ key = 'V', mods = 'CTRL', action = act.PasteFrom 'Clipboard' },}
config.mouse_bindings = mouse_bindings

-- There are mouse binding to mimc Windows Terminal and let you copy
-- To copy just highlight something and right click. Simple
mouse_bindings = {
  {
    event = { Down = { streak = 3, button = 'Left' } },
    action = wezterm.action.SelectTextAtMouseCursor 'SemanticZone',
    mods = 'NONE',
  },
 {
  event = { Down = { streak = 1, button = "Right" } },
  mods = "NONE",
  action = wezterm.action_callback(function(window, pane)
   local has_selection = window:get_selection_text_for_pane(pane) ~= ""
   if has_selection then
    window:perform_action(act.CopyTo("ClipboardAndPrimarySelection"), pane)
    window:perform_action(act.ClearSelection, pane)
   else
    window:perform_action(act({ PasteFrom = "Clipboard" }), pane)
   end
  end),
 },
}

-- This is used to make my foreground (text, etc) brighter than my background
config.foreground_text_hsb = {
  hue = 1.0,
  saturation = 1.2,
  brightness = 1.5,
}

-- This is used to set an image as my background 
config.background = {
    {
        source = { File = {path = 'C:/Users/someuserboi/Pictures/Backgrounds/theone.gif', speed = 0.2}},
 opacity = 0.9,
 width = "100%",
 hsb = {brightness = 0.5},
    }
}

-- IMPORTANT: Sets WSL2 UBUNTU-22.04 as the defualt when opening Wezterm
config.default_domain = 'WSL:Ubuntu-24.04'
 config.enable_tab_bar = false
config.window_decorations = "RESIZE"
config.window_background_opacity = 0.95
config.macos_window_background_blur = 10
config.color_scheme = 'Tokyonight'

config.colors = {
  foreground = "#C0CAF5",
  background = "#1A1B26",

  cursor_bg = "#7AA2F7",
  cursor_border = "#7AA2F7",
  cursor_fg = "#1A1B26",

  selection_bg = "#33467C",
  selection_fg = "#C0CAF5",

  ansi = {
    "#15161E", -- black
    "#F7768E", -- red
    "#9ECE6A", -- green
    "#E0AF68", -- yellow
    "#7AA2F7", -- blue
    "#BB9AF7", -- magenta
    "#7DCFFF", -- cyan
    "#A9B1D6", -- white
  },

  brights = {
    "#414868", -- bright black
    "#F7768E", -- bright red
    "#9ECE6A", -- bright green
    "#E0AF68", -- bright yellow
    "#7AA2F7", -- bright blue
    "#BB9AF7", -- bright magenta
    "#7DCFFF", -- bright cyan
    "#C0CAF5", -- bright white
  },
}


return config
