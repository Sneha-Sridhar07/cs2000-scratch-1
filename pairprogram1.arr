use context url-file("https://raw.githubusercontent.com/neu-pdi/cs2000-public-resources/refs/heads/main/static/","cs2000.arr")

fun extension(r :: String) -> String: 
  doc: "returns the part after the dot with no dot"
  string-to-lower(string-substring(r, string-index-of(r,".") + 1, string-length(r)))
where: 
  extension("photo.PNG") is "png" 
  extension("notes.txt") is "txt" 
  extension("logo.jpg") is "jpg"
end 

fun base-name(c :: String) -> String: 
  doc: "returns the part before the dot, unchanged" 
  string-substring(c, 0, string-index-of(c, "."))
where: 
  base-name("photo.PNG") is "photo" 
  base-name("notes.txt") is "notes" 
  base-name("logo.jpg") is "logo"
end


fun i-image(t :: String) -> Boolean: 
  doc: "returns whether its extension is png or jpg" 
  if extension(t) == "png": 
    true
  else if extension(t) == "jpg": 
    true 
  else: 
    false 
  end 
where: 
  i-image("photo.PNG") is true 
  i-image("logo.jpg") is true 
  i-image("notes.txt") is false
  i-image("read.me") is false 
end

fun display-line(k :: String) -> String: 
  doc: "returns the base name with an extension after" 
  if i-image(k) == true: 
    k + " (image)"
  else: 
    k + " (file)"
  end 
where: 
  display-line("photo.png") is "photo.png (image)"
  display-line("notes.txt") is "notes.txt (file)" 
  display-line("logo.jpg") is "logo.jpg (image)"
end
  

fun file-icon(p :: String) -> Image: 
  doc: "returns the file as an image" 

  
  background = rectangle(60, 100, "solid", "white") 
  
  mountain = triangle(40, "solid", "brown")
  
  sun =  circle(15, "solid", "yellow") 
  
  background-sun = overlay-xy(sun,0, 0, background)
  
  final-image = overlay-xy(mountain, 0, -65, background-sun)
  
  if i-image(p) == true: 
    final-image
  else: 
    mountain
  end 
end
  