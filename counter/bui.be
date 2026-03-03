def init()
  menu.set_items('Tap me')
end

def draw()
  var count = app_state.get('count')
  if count == nil count = 0 end
  var w = display.width()
  var h = display.height()
  display.draw_string(w / 2 - 20, h / 2 - 5, 'Count: ' + str(count))
end

def on_menu(index)
  if index == 0  # 'Tap me'
    var count = app_state.get('count')
    if count == nil count = 0 end
    count = count + 1
    app_state.set('count', count)
  end
end

def cleanup()
  print('counter bui: cleanup')
end
