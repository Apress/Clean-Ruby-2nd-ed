def perform_countdown(starting_number)
  i = starting_number
  for _ in 1..starting_number
    puts i
    i -= 1
  end

  return nil
end

# ----

def countdown(start)
  start.downto(1) { |count| puts count }
end

# ----

def handle_event(event)
  if event[:type] == "purchase"
    puts "Shipping order #{event[:purchase_id]}"
  elsif event[:type] == "return"
    puts "Issuing return label for order #{event[:purchase_id]}"
  else
    puts "Unknown event type: #{event[:type]}"
  end
end

# ----

def handle_event(event)
  case event
  in { type: "purchase", purchase_id: }
    puts "Shipping order #{purchase_id}"
  in { type: "return", purchase_id: }
    puts "Issuing return label for order #{purchase_id}"
  else
    puts "Unknown event"
  end
end

# ----

attributes = ["Carleton", "Clean Ruby", "Programming"]

case attributes
in [name, title, category]
  puts "Place #{title} by #{name} in #{category} section"
else
  puts "Unknown book data format"
end

# ----

Product = Data.define(:name, :category)
product1 = Product.new(name: "The Postman", category: :movie)

case product1
in Product[name:, category: :movie]
  puts "#{name} is a movie"
else
  puts "Unknown category"
end

# ----

User = Data.define(:name) do
  include Comparable

  def <=>(other)
    name <=> other.name
  end
end

users = [
  User.new(name: "bob1"),
  User.new(name: "player1"),
  User.new(name: "geralt_123"),
  User.new(name: "bob1")
]

unique_users = users.uniq
sorted_users = unique_users.sort
usernames = sorted_users.map(&:name)

# ----

User = Data.define(:name) do
  include Comparable

  def <=>(other)
    name <=> other.name
  end
end

users = [
  User.new(name: "bob1"),
  User.new(name: "player1"),
  User.new(name: "geralt_123"),
  User.new(name: "bob1")
]

usernames = users.uniq.sort.map(&:name)

# ----

class HtmlBuilder
  def initialize(start_tag:)
    @root  = { tag: start_tag, children: [] }
    @stack = [@root]
  end

  def tag(name)
    node = { tag: name, children: [] }
    current[:children] << node
    @stack << node
    self
  end

  def end_tag
    @stack.pop if @stack.size > 1
    self
  end

  def text(content)
    current[:children] << content
    self
  end

  def to_html
    render(@root)
  end

  private

  def current
    @stack.last
  end

  def render(node)
    return node unless node.is_a?(Hash)

    opening = "<#{node[:tag]}>"
    inner   = node[:children].map { |child| render(child) }.join
    closing = "</#{node[:tag]}>"
    "#{opening}#{inner}#{closing}"
  end
end

html = HtmlBuilder.new(start_tag: :div)
  .tag(:h1).text("Clean Ruby").end_tag
  .tag(:p).text("Write better code").end_tag
  .to_html

puts html

# ----

Product.where(category: :book)
  .order(:published_at)
  .limit(10)

# ----

Profile = Data.define(:name, :address)
Address = Data.define(:street, :city, :state)

address = Address.new(street: "123 main st", city: "New York", state: "NY")
profile = Profile.new(name: "Carleton", address: address)

def print_address(profile)
  return if profile.nil? || profile.address.nil?

  puts "#{profile.name} lived at #{profile.address.state}"
end

print_address(profile)

# ----

Profile = Data.define(:name, :address)
Address = Data.define(:street, :city, :state)

address = Address.new(street: "123 main st", city: "New York", state: "NY")
profile = Profile.new(name: "Carleton", address: address)

def print_address(profile)
  puts "#{profile&.name} lived at #{profile&.address&.state}"
end

print_address(profile)

# ----

intro = "Hello, my name is "
puts intro.concat("Carl")

# ----

# frozen_string_literal: true
intro = "Hello, my name is "
puts intro.concat("Carl")

# ----

# frozen_string_literal: true
intro = String.new("Hello, my name is ")
puts intro.concat("Carl")

# ----

numbers = [1, 2, 3, 4, 5]
squared = []
i = 0

while i < numbers.length
  squared << numbers[i] * numbers[i]
  i += 1
end

puts squared.inspect

# ----

numbers = [1, 2, 3, 4, 5]
squared = numbers.map { |num| num * num }

puts squared.inspect

# ----

def create_user(username, password, type, locale)
  # ...
end

create_user("user1", "password1", "user", :en)

# ----

create_user("password1", "user1", "user", :en)

# ----

def create_user(username:, password:, type:, locale: :en)
  # ...
end

create_user(username: "user1", password: "password1", type: "user")

# ----

user_attrs = { username: "user1", password: "password1", type: "user", locale: :en }
create_user(**user_attrs)

# ----

def multiply(a, b)
  a * b
end

multiply(2, 2)

# ----

def multiply(a:, b:)
  a * b
end

multiply(a: 2, b: 2)

# ----

Product = Data.define(:name, :category)

product1 = Product.new(name: "Product1", category: :book)

# ----

Product = Data.define(:name, :category)

product1 = Product.new(name: "Product1", category: :book)
product2 = product1.with(name: "Product2")

# ----

Product = Struct.new(:name, :category)

product1 = Product.new(name: "Product1", category: :book)
product1.name = "new name"

# ----

Product = Data.define(:name, :category)

products = [
  Product.new(name: "The Postman", category: :movie),
  Product.new(name: "Star Control 2", category: :video_game),
  Product.new(name: "How Do You Live?", category: :book)
]

products.map { |product| product.name }

# ----

Product = Data.define(:name, :category)

products = [
  Product.new(name: "The Postman", category: :movie),
  Product.new(name: "Star Control 2", category: :video_game),
  Product.new(name: "How Do You Live?", category: :book)
]

products.map(&:name)
