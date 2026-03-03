var labels = {}
var types = ['text', 'position', 'telemetry', 'nodeinfo']

def update_labels(counts_json)
  for t : types
    var lbl = labels.find(t)
    if lbl
      var n = 0
      if counts_json != nil
        var v = json.get_int(counts_json, t)
        if v != nil n = v end
      end
      ui.set_text(lbl, t + ': ' + str(n))
    end
  end
end

def init()
  var root = ui.root()
  var y = 10
  for t : types
    labels[t] = ui.label(root, t + ': 0')
    ui.set_pos(labels[t], 10, y)
    y = y + 30
  end
  update_labels(app_state.get('counts'))
end

def on_state_changed(key, value)
  if key == 'counts'
    update_labels(value)
  end
end
