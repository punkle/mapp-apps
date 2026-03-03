var jokes = [
  "Why do programmers prefer dark mode?\nBecause light attracts bugs.",
  "Why did the mesh node go to therapy?\nIt had too many unresolved connections.",
  "What do you call a radio that tells jokes?\nA pun transmitter.",
  "Why was the LoRa packet so calm?\nIt had a long range of emotions.",
  "How do mesh networks say goodbye?\nThey don't, they just fade out.",
  "Why don't antennas ever get lonely?\nThey always have good connections.",
  "What did one node say to the other?\nI feel like we're on the same frequency.",
  "Why did the GPS go to school?\nTo improve its position in life.",
  "What's a radio's favorite dance?\nThe frequency hop.",
  "Why was the firmware update nervous?\nIt had too many issues to address."
]

var joke_index = 0
var label = nil

def get_joke()
  var j = jokes[joke_index % size(jokes)]
  joke_index += 1
  return j
end

def init()
  var root = ui.root()

  var cached = app_state.get('joke')
  var text
  if cached != nil
    text = cached
  else
    text = get_joke()
  end

  label = ui.label(root, text)
  ui.set_pos(label, 10, 10)

  var btn = ui.button(root, 'New Joke')
  ui.set_pos(btn, 10, 120)
  ui.set_size(btn, 140, 45)
  ui.on_click(btn, def ()
    var j = get_joke()
    app_state.set('joke', j)
    ui.set_text(label, j)
  end)
end

def on_state_changed(key, value)
  if key == 'joke' && label
    ui.set_text(label, value)
  end
end

def cleanup()
end
