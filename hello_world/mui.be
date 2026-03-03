def init()
  var root = ui.root()
  var label = ui.label(root, 'Hello, World!')
  ui.set_pos(label, 10, 10)
end

def cleanup()
  print('mui: cleanup')
end
