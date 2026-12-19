-- tmux
rex.bind("ctrl+t>ctrl+t", "pane.send_key", { key = "ctrl+t" })
rex.bind("ctrl+t>r", "client.config.reload")
rex.bind("ctrl+t>enter", "client.tab.new")
rex.bind("alt+enter", "client.tab.new")
rex.bind("ctrl+t>s", "pane.split", { direction = "down" })
rex.bind("ctrl+t>v", "pane.split", { direction = "right" })
rex.bind("ctrl+t>h", "pane.focus", { direction = "left" })
rex.bind("ctrl+t>j", "pane.focus", { direction = "down" })
rex.bind("ctrl+t>k", "pane.focus", { direction = "up" })
rex.bind("ctrl+t>l", "pane.focus", { direction = "right" })
rex.bind("alt+h", "pane.focus", { direction = "left" })
rex.bind("alt+j", "pane.focus", { direction = "down" })
rex.bind("alt+k", "pane.focus", { direction = "up" })
rex.bind("alt+l", "pane.focus", { direction = "right" })
rex.bind("ctrl+t>shift+h", "pane.resize", { amount = 5, direction = "left" })
rex.bind("ctrl+t>shift+j", "pane.resize", { amount = 5, direction = "down" })
rex.bind("ctrl+t>shift+k", "pane.resize", { amount = 5, direction = "up" })
rex.bind("ctrl+t>shift+l", "pane.resize", { amount = 5, direction = "right" })
rex.bind("alt+shift+h", "pane.resize", { amount = 5, direction = "left" })
rex.bind("alt+shift+j", "pane.resize", { amount = 5, direction = "down" })
rex.bind("alt+shift+k", "pane.resize", { amount = 5, direction = "up" })
rex.bind("alt+shift+l", "pane.resize", { amount = 5, direction = "right" })
rex.bind("ctrl+t>n", "client.tab.next")
rex.bind("ctrl+t>p", "client.tab.previous")
rex.bind("alt+n", "client.tab.next")
rex.bind("alt+p", "client.tab.previous")
rex.bind("alt+1", "client.tab.goto", { index = 1 })
rex.bind("alt+2", "client.tab.goto", { index = 2 })
rex.bind("alt+3", "client.tab.goto", { index = 3 })
rex.bind("alt+4", "client.tab.goto", { index = 4 })
rex.bind("alt+5", "client.tab.goto", { index = 5 })
rex.bind("alt+6", "client.tab.goto", { index = 6 })
rex.bind("alt+7", "client.tab.goto", { index = 7 })
rex.bind("alt+8", "client.tab.goto", { index = 8 })
rex.bind("alt+9", "client.tab.goto", { index = 9 })
rex.bind("ctrl+up", "pane.balance")
rex.bind("ctrl+left", "pane.balance")
rex.bind("ctrl+t>shift+n", "session.next")
rex.bind("ctrl+t>shift+p", "session.previous")
rex.bind("alt+shift+n", "session.next")
rex.bind("alt+shift+p", "session.previous")
rex.bind("ctrl+t>shift+r", "session.rename")
rex.bind("ctrl+t>q", "pane.close")
rex.bind("alt+q", "pane.close")
rex.bind("ctrl+t>shift+x", "client.tab.close")
rex.bind("ctrl+t>shift+d", "session.close")
rex.bind("alt+m", "pane.zoom")

-- Open tig status in a floating pane at the focused pane's directory
rex.action{
  name  = "tig_popup",
  title = "Open tig in Floating Pane",
  run   = function(ctx)
    local proc = rex.block.call("com.superlogical.terminal", "process", { block_id = ctx.block_id })
    local cwd = proc and proc.foreground and proc.foreground.cwd
    local _, err = rex.session.new_layer{
      bounds = { 0.05, 0.05, 0.9, 0.9 },
      focus  = true,
      layout = rex.layout.block{
        flavor  = "com.superlogical.terminal.shell",
        options = { command = { "tig", "status" }, cwd = cwd },
      },
    }
    if err ~= nil then error(err, 0) end
  end,
}
rex.bind("alt+o", "tig_popup")

-- Alacritty
rex.bind("ctrl+0", "client.font.reset")
rex.bind("ctrl+=", "client.font.increase")
rex.bind("ctrl+shift+=", "client.font.increase")
rex.bind("ctrl+-", "client.font.decrease")
