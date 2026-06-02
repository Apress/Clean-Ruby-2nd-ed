console.log("Counting to ten:");
for (let i = 0; i < 10; i++) {
  console.log(i + 1);
}

# ----

puts "Counting to ten:"
1.upto(10) { |count| puts count }

# ----

puts "Counting to ten:"
1.upto(10){puts _1}

# ----

int[] ages = { 5, 40, 23, 6, 10 };
List<int> adults = new List<int>();

for (int i = 0; i < ages.Length; i++)
{
    if (ages[i] >= 18)
    {
      adults.Add(ages[i]);
    }
}
string result = string.Join(", ", adults);
Console.WriteLine("Adults ages: " + result);

# ----

// Initializer; condition; increment
for (int i = 0; i < 10; i++) {
}

# ----

ages = [5, 40, 23, 6, 10]
adults = ages.select { |age| age >= 18 }
puts "Adults ages: #{adults.join(', ')}"

# ----

people = [{name: "Jerry", age: 55}, {name: "Annet", age: 70}]
people.each do |person|
  person[:retired] = person[:age] > 65
end

# ----

numbers = [1, 2, 3, 4, 5]
doubled_numbers = []

numbers.each do |num|
  doubled_numbers << num * 2
end

puts doubled_numbers.join(",")
=> 2,4,6,8,10

# ----

numbers = [1, 2, 3, 4, 5]

doubled_numbers = numbers.map { |num| num * 2 }

puts doubled_numbers.join(",")
=> 2,4,6,8,10

# ----

fruits = [{name: "Banana"}, {name: "Apple"} ]

fruit_names = fruits.collect { |fruit| fruit[:name] }

puts fruit_names.join(",")
=> Banana,Apple

# ----

products = [
  {name: "Ico", category: :video_game},
  {name: "Spirit Away", category: :movie }
]

video_games = products.select do |product|
  product[:category] == :video_game
end

video_games.inspect
=> [{name: "Ico", category: :video_game}]

# ----

products = [
  {name: "Ico", category: :video_game},
  {name: "Spirit Away", category: :movie },
  {name: "Call of Duty 32", category: :video_game}
]

best_game_ever = products.find do |product|
  product[:category] == :video_game  && product[:name] == "Ico"
end

best_game_ever.inspect
=> {:name=>"Ico", :category=>:video_game}

# ----

products = [
  {name: "Ico", category: :video_game},
  {name: "Spirit Away", category: :movie },
  {name: "Redwall", category: :book }
]

not_video_games = products.reject do |product|
  product[:category] == :video_game
end

puts not_video_games.inspect
=> [{name: "Spirit Away", category: :movie}, {name: "Redwall", category: :book}]

# ----

numbers = [1, 2, 3, 4, 5]

doubled_numbers = numbers.map { |num| num * 2 }

puts doubled_numbers.join(",")
=> 2,4,6,8,10

# ----

raw_tags = [" Ruby ", "(programming)", "meta Programming"]

tags = raw_tags.map do |tag|
  tag.strip
     .gsub(/\A[^\w]+|[^\w]+\z/, '') # drop non-word chars
     .downcase
     .gsub(/\s+/, '_')
     .to_sym
end

=> [:ruby, :programming, :meta_programming]

# ----

def normalize_tag(tag)
  tag.strip
     .gsub(/\A[^\w]+|[^\w]+\z/, '') # drop non-word chars
     .downcase
     .gsub(/\s+/, '_')
     .to_sym
end

raw_tags = [" Ruby ", "(programming)", "meta Programming"]

tags = raw_tags.map { |tag| normalize_tag(tag) }

=> [:ruby, :programming, :meta_programming]

# ----

products = [
  { name: "Eggs", price: 15 },
  { name: "Chicken", price: 25 },
  { name: "Milk", price: 5 },
  { name: "Steak", price: 30 },
  { name: "Ice Cream", price: 10 }
]

budget = 50
running_total = 0
shopping_cart = []

products.each do |product|
  if running_total + product[:price] <= budget
    running_total += product[:price]
    shopping_cart << product
  end
end

puts "Final Cart: #{shopping_cart.inspect}"
Final Cart: [{:name=>"Eggs", :price=>15}, {:name=>"Chicken", :price=>25}, {:name=>"Milk", :price=>5}]

puts "Total Spent: $#{running_total}"
Total Spent: $45

# ----

products = [
  { name: "Milk", price: 15 },
  { name: "Chicken", price: 25 },
  { name: "Apples", price: 5 },
  { name: "Steak", price: 30 },
  { name: "Ice Cream", price: 10 }
]

budget = 50
running_total = 0
shopping_cart = []

products.each do |product|
  break if running_total + product[:price] > budget

  running_total += product[:price]
  shopping_cart << product
end

puts "Final Cart: #{shopping_cart.inspect}"
puts "Total Spent: $#{running_total}"

# ----

running_total = 0

shopping_cart = products.take_while do |product|
  next_total = running_total + product[:price]

  if next_total <= budget
    running_total = next_total
    true
  else
    false
  end
end

puts "Final Cart: #{shopping_cart.inspect}"
puts "Total Spent: $#{running_total}"

# ----

Person = Data.define(:first_name, :last_name)

names = [
  "Carleton DiLeo",
  "Geralt",
  "Trip Hawkins"
]

def create_person(name)
  first_name, last_name = if name != nil
    if name.include? " "
      name.split(" ")
    else
      [name, nil]
    end
  else
    [nil, nil]
  end

  Person.new(first_name: first_name, last_name: last_name)
end

people = names.map { |name| create_person(name) }

# ----

Person = Data.define(:first_name, :last_name)

names = [
  "Carleton DiLeo",
  "Geralt",
  "Trip Hawkins"
]

def split_name(name)
  return [nil, nil] unless name
  return [name, nil] unless name.include?(" ")

  name.split(" ")
end

def create_person(name)
  first_name, last_name = split_name(name)
  Person.new(first_name: first_name, last_name: last_name)
end

people = names.map { |name| create_person(name) }
