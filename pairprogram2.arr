use context url-file("https://raw.githubusercontent.com/neu-pdi/cs2000-public-resources/refs/heads/main/static/","cs2000.arr")

# Part 1 #

import lists as L
import math as M 

fun change(event :: String) -> Number: 
  doc: "how much each event changes the number of people in the room" 
  if event == "in": 
    1
  else if event == "out": 
    -1 
  else: 
    4
  end
where: 
  change("in") is 1
  change("out") is -1 
  change("group") is 4 
end 

# Part 2 #

fun changes(door-logs :: List<String>) -> List<Number>: 
  doc: "takes a door log and returns the change from the event" 
  L.map(change, door-logs) 
where: 
  L.map(change, [L.list: "in", "group", "out"]) is [L.list: 1, 4, -1]
  L.map(change, [L.list: "group"]) is [L.list: 4]
  L.map(change, [L.list: 
    ]) is [L.list: ]
end 


# Part 3 # 

fun peak-crowd(door-logs-two :: List<String>) -> List<Number>:
  doc: "takes a door log and returns the peak crowd" 
  original = changes(door-logs-two)
  var peak-guest = 0 
  var running-total = 0 
  for each(value from orginal): 
    


