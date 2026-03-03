def init()
  var root = ui.root()

  var count = app_state.get('count')
  if count == nil count = 0 end

  var label = ui.label(root, 'Count: ' + str(count))
  ui.set_pos(label, 10, 10)

  var btn = ui.button(root, 'Tap me')
  ui.set_pos(btn, 10, 40)
  ui.set_size(btn, 120, 40)
  ui.on_click(btn, def ()
    count += 1
    app_state.set('count', count)
    ui.set_text(label, 'Count: ' + str(count))
  end)
end

def cleanup()
  print('counter mui: cleanup')
end
