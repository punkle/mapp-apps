def draw()
  var counts = app_state.get('counts')
  var y = 2
  var types = ['text', 'position', 'telemetry', 'nodeinfo']
  for t : types
    var n = 0
    if counts != nil
      var v = json.get_int(counts, t)
      if v != nil n = v end
    end
    display.draw_string(2, y, t + ': ' + str(n))
    y = y + 12
  end
end
