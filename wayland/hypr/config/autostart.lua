hl.on("hyprland.start", function()
  hl.exec_cmd("wl-paste --type text --watch cliphist store")
  hl.exec_cmd("wl-paste --type image --watch cliphist store")
  hl.exec_cmd("serpantinumd start")
  -- Start any personal applications in your local config instead.
  hl.exec_cmd('[ ! -x "$HOME/.local/bin/cachyos-rice-theme-tools" ] || "$HOME/.local/bin/cachyos-rice-theme-tools" watch')
  hl.exec_cmd('[ ! -x "$HOME/.local/bin/cachyos-rice-theme-tools" ] || "$HOME/.local/bin/cachyos-rice-theme-tools" start')
end)
