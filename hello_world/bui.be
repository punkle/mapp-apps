# hello_world - Built-in UI

def init()
  print('bui: init')
end

def draw()
  var w = display.width()
  var h = display.height()
  display.draw_string(w / 2 - 30, h / 2 - 5, 'Hello, World!')
end

def cleanup()
  print('bui: cleanup')
end
