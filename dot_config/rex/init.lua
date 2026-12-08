-- ============================================================================
-- Keybindings
-- ============================================================================

-- Global
rex.bind("ctrl+cmd+t", "client.visibility.toggle")

-- Remote hosts
rex.bind("ctrl+cmd+c", "client.host.connect")
rex.bind("ctrl+cmd+x", "client.host.disconnect")

-- ============================================================================
-- Preferences
-- ============================================================================

rex.action {
  name = "initialize_preferences",
  title = "Initialize Preferences",
  run = function()
    -- Interface
    rex.client.queue("client.setting.interface.appearance.scheme", {
      value = "dark",
    })
    rex.client.queue("client.setting.interface.appearance.style", {
      value = "glass",
    })

    -- Themes
    local config_home = os.getenv("XDG_CONFIG_HOME")
      or (os.getenv("HOME") .. "/.config")
    local themes_dir = config_home .. "/rex/themes"
    rex.client.queue("client.theme.import", {
      path = themes_dir .. "/Catppuccin Latte",
    })
    rex.client.queue("client.theme.import", {
      path = themes_dir .. "/Catppuccin Frappe",
    })

    -- Font
    rex.client.queue("client.setting.terminal.typography.font", {
      value = "AnnotationM Nerd Font",
    })
    rex.client.queue("client.setting.terminal.typography.size", {
      value = 17,
    })

    -- Terminal
    rex.client.queue("client.setting.terminal.colors.display_p3", {
      value = true,
    })
    rex.client.queue("client.setting.terminal.cursor.shaders", {
      value = true,
    })
    rex.client.queue("client.setting.terminal.scrolling.smooth", {
      value = true,
    })
    rex.client.queue("client.setting.terminal.selection.copy_on_select", {
      value = true,
    })
    rex.client.queue("client.setting.terminal.selection.play_animation_on_copy", {
      value = true,
    })
  end,
}
