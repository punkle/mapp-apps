var text = 0
var position = 0
var telemetry = 0
var nodeinfo = 0

def init()
  # Restore from persisted state
  var saved = app_state.get('counts')
  if saved != nil
    var v = json.get_int(saved, 'text')
    if v != nil text = v end
    v = json.get_int(saved, 'position')
    if v != nil position = v end
    v = json.get_int(saved, 'telemetry')
    if v != nil telemetry = v end
    v = json.get_int(saved, 'nodeinfo')
    if v != nil nodeinfo = v end
  end
end

def save()
  var j = '{"text":' + str(text) + ',"position":' + str(position)
  j += ',"telemetry":' + str(telemetry) + ',"nodeinfo":' + str(nodeinfo) + '}'
  app_state.set('counts', j)
end

def on_mesh_event(event)
  var t = json.get_string(event, 'type')
  if t == 'text' text += 1
  elif t == 'position' position += 1
  elif t == 'telemetry' telemetry += 1
  elif t == 'nodeinfo' nodeinfo += 1
  end
  save()
end
