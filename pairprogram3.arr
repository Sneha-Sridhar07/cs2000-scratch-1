use context url-file("https://raw.githubusercontent.com/neu-pdi/cs2000-public-resources/refs/heads/main/static/","cs2000.arr")

data Prep:
  | ready
  | task(action :: String, minutes :: Number, rest :: Prep)
end

data Dish:
  | ingredient(name :: String, prep :: Prep)
  | combine(step :: String, minutes :: Number, part-a :: Dish, part-b :: Dish)
end

tortillas = ingredient("tortillas", task("warm", 2, ready))
beans = ingredient("black beans", task("rinse", 1, task("heat", 6, ready)))
tomato = ingredient("tomato", task("wash", 1, task("dice", 4, ready)))
onion = ingredient("onion", task("peel", 1, task("dice", 3, ready)))
cilantro = ingredient("cilantro", task("wash", 1, task("chop", 2, ready)))

salsa = combine("stir", 2, combine("toss", 1, tomato, onion), cilantro)
filling = combine("fill", 3, tortillas, beans)
tacos = combine("top", 1, filling, salsa)


# Part 1 #

fun prep-minutes(prep :: Prep) -> Number:
  doc: "returns the total minutes needed to complete all prep tasks"
  cases (Prep) prep: 
    | ready => 0 
    | task(action, minutes, rest) =>
      minutes + prep-minutes(rest)
  end
where:
  prep-minutes(ready) is 0
  prep-minutes(task("warm", 2, ready)) is 2
  prep-minutes(task("wash", 1, task("dice", 4, ready))) is 5
end 

# Part 2 # 

fun solo-minutes(dish :: Dish) -> Number:
  doc: "returns the total minutes needed for one cook to make a dish"
  cases (Dish) dish:
    | ingredient(name, prep) =>
      prep-minutes(prep)
    | combine(step, minutes, part-a, part-b) =>
      minutes + solo-minutes(part-a) + solo-minutes(part-b)
  end
where:
  solo-minutes(tomato) is 5
  solo-minutes(filling) is 12
  solo-minutes(salsa) is 15
  solo-minutes(tacos) is 28
end

# Part 3 # 

fun crew-minutes(dish :: Dish) -> Number:
  doc:"returns the minutes needed to make a dish with enough helpers"
  cases (Dish) dish:
    | ingredient(name, prep) =>
      prep-minutes(prep)
    | combine(step, minutes, part-a, part-b) =>
      minutes +
      if crew-minutes(part-a) > crew-minutes(part-b):
        crew-minutes(part-a)
      else:
        crew-minutes(part-b)
      end
  end
where:
  crew-minutes(tomato) is 5
  crew-minutes(filling) is 10
  crew-minutes(salsa) is 8
  crew-minutes(tacos) is 11
end

# Part 4 #

fun prep-report(dish :: Dish) -> String: 
  doc: "returns a string saying how many minutes it takes to cook alone and with helpers"
  
  "Alone:" + num-to-string(solo-minutes(dish)) + " with helpers: " + num-to-string(crew-minutes(dish)) + "min"
  
where:
prep-report(tacos) is "Alone: 28 min, with helpers: 11 min" 
prep-report(salsa) is "Alone: 15 min, with helpers: 8 min" 
prep-report(tortillas) is "Alone: 2 min, with helpers: 2 min" 
end 


# Part 5 # 

fun has-action(prep :: Prep, action :: String) -> Boolean: 
  doc: "checks whether a prep list includes an action" 
  cases (Prep) prep: 
    | ready => false 
    | task(current-action, minutes, rest) => (action-now == action) or has-action(rest,action)  
  end 
where:
  has-action(ready, "wash") is false
  has-action(task("wash", 1, ready), "wash") is true
  has-action(task("dice", 4, ready), "wash") is false
end



   
      