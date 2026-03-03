var joke_text = nil
var request = nil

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

def get_fallback()
  var j = jokes[joke_index % size(jokes)]
  joke_index += 1
  return j
end

def parse_joke(resp)
  if resp == nil || resp == ""
    return get_fallback()
  end
  var joke_type = json.get_string(resp, "type")
  if joke_type == "single"
    var j = json.get_string(resp, "joke")
    if j != nil
      return j
    end
    return get_fallback()
  elif joke_type == "twopart"
    var setup = json.get_string(resp, "setup")
    var delivery = json.get_string(resp, "delivery")
    if setup && delivery
      return setup + "\n" + delivery
    end
  end
  return get_fallback()
end

def fetch_joke()
  if http.is_connected()
    request = http.get("https://v2.jokeapi.dev/joke/Any?safe-mode")
    if !request
      joke_text = get_fallback()
    end
  else
    joke_text = get_fallback()
  end
end

def init()
  menu.set_items('New Joke')
  var cached = app_state.get('joke')
  if cached != nil
    joke_text = cached
  end
  fetch_joke()
end

def draw()
  if request
    var response = request.response()
    if response != nil
      request = nil
      joke_text = parse_joke(response)
      app_state.set('joke', joke_text)
    end
  end

  var w = display.width()
  if request
    display.draw_string_wrapped(2, 2, w - 4, "Loading joke...")
  elif joke_text != nil
    display.draw_string_wrapped(2, 2, w - 4, joke_text)
  end
end

def on_menu(index)
  if index == 0
    fetch_joke()
  end
end

def cleanup()
end
