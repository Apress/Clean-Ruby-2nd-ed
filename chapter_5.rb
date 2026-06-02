CLS
# Generate random number
randomNumber = INT(RND * 10) + 1

# Ask user for input
PRINT "Pick a number between 1 and 10"
INPUT guess

# Check answer
IF guess = randomNumber THEN
  PRINT "You guessed correctly!"
ELSE
  PRINT "You guessed wrong. The correct answer was " + randomNumber
END IF

# ----

car_model = "Nissan"
age = 30
user = User.new

# ----

class Player
  attr_accessor :time_until_spawn, :health
end

# Boolean logic directly in an if statement
def respawn(player)
  if player.time_until_spawn <= 0 && player.health == 0
    respawn_at_base
  end
end

def respawn_at_base
  puts "Player respawned at base"
end

# ----

player = Player.new
player.time_until_spawn = 0
player.health = 0

respawn(player)

# ----

class Player
  attr_accessor :time_until_spawn, :health
end

# Boolean logic stored in a variable
def respawn(player)
  ready_to_spawn = player.time_until_spawn <= 0 && player.health == 0

  respawn_at_base if ready_to_spawn
end

def respawn_at_base
  puts "Player respawned at base"
end

player = Player.new
player.time_until_spawn = 0
player.health = 0

respawn(player)

# ----

class User
  attr_accessor :type, :enabled

  def initialize(type:, enabled:)
    @type = type
    @enabled = enabled
  end

  def editor?
    type == :editor
  end

  def disabled?
    !enabled
  end
end

user = User.new(type: :editor, enabled: true)

if !user.nil? && user.editor? && !user.disabled?
  puts "The user is allowed to edit articles"
end

# ----

serial_number = "123abc"
valid = true || serial_number_typo == "321"

puts "Is valid? #{valid}"
# => Is valid? true

# ----

# => undefined local variable or method `serial_number_typo' for main:Object (NameError)

# ----

class User
  attr_accessor :type, :enabled

  def initialize(type:, enabled:)
    @type = type
    @enabled = enabled
  end

  def editor?
    type == :editor
  end

  def disabled?
    !enabled
  end
end

user = nil

user_exists = !user.nil?
can_edit = user.editor? && !user.disabled?

if user_exists && can_edit
  puts "The user is allowed to edit articles"
end

# ----

# => undefined method `editor?' for nil:NilClass (NoMethodError)

# ----

class User
  attr_accessor :type, :enabled

  def initialize(type:, enabled:)
    @type = type
    @enabled = enabled
  end

  def editor?
    type == :editor
  end

  def disabled?
    !enabled
  end
end

def edit_articles?(user)
  user_exists = !user.nil?
  return false unless user_exists

  can_edit = user.editor? && !user.disabled?
  user_exists && can_edit
end

user = User.new(type: :editor, enabled: true)

if edit_articles?(user)
  puts "The user is allowed to edit articles"
end

edit_articles?(nil)

# ----

class Order
  attr_reader :items, :paid

  # Expects keyword arguments for clarity
  def initialize(items:, paid:)
    @items = items
    @paid = paid
  end
end

class Item
  attr_reader :delivered

  def initialize(delivered:)
    @delivered = delivered
  end
end

# Sends the email when the order is fulfilled
def notify_order_fulfilled(email:, order:)
  items_delivered = order.items.all?(&:delivered)

  if order.paid && items_delivered
    OrderMailer.completed(email, order).deliver_later
  end
end

# Example usage
items = [Item.new(delivered: false), Item.new(delivered: true)]
order = Order.new(items: items, paid: true)

notify_order_fulfilled(email: "contact@apress.com", order: order)

# ----

class Order
  attr_reader :items, :paid

  def initialize(items:, paid:)
    @items = items
    @paid = paid
  end
end

class Item
  attr_reader :delivered

  def initialize(delivered:)
    @delivered = delivered
  end
end

# Sends the email when the order is fulfilled
def notify_order_fulfilled(email:, order:)
  if order_fulfilled?(order)
    OrderMailer.completed(email, order).deliver_later
  end
end

def order_fulfilled?(order)
  items_delivered = order.items.all?(&:delivered)
  order.paid && items_delivered
end

# Example usage
items = [Item.new(delivered: false), Item.new(delivered: true)]
order = Order.new(items: items, paid: true)

notify_order_fulfilled(email: "contact@apress.com", order: order)

# ----

class Order
  attr_reader :items, :paid

  def initialize(items:, paid:)
    @items = items
    @paid = paid
  end

  # Explicit predicate for readability
  def paid?
    @paid
  end
end

class Item
  attr_reader :delivered

  def initialize(delivered:)
    @delivered = delivered
  end

  # Explicit predicate for readability
  def delivered?
    @delivered
  end
end

# Sends the email when the order is fulfilled
def email_order_fulfilled(email:, order:)
  if order_fulfilled?(order)
    OrderMailer.completed(email, order).deliver_later
  end
end

def order_fulfilled?(order)
  items_delivered = order.items.all?(&:delivered?)
  order.paid? && items_delivered
end

# Example usage
items = [Item.new(delivered: false), Item.new(delivered: true)]
order = Order.new(items: items, paid: true)

email_order_fulfilled(email: "contact@apress.com", order: order)

# ----

if !user_authenticated?
  # Do something
end

# ----

unless user_authenticated?
  # Do something
end

# ----

redirect_to :login unless user_authenticated?

# ----

if a > b
  result = "A is greater"
else
  result = "B is greater"
end

# ----

result = a > b ? "A is greater" : "B is greater"

# ----

result = if a > b
  "A is greater"
else
  "B is greater"
end

# ----

result = logged_in? && admin? ? "Admin logged In" : "Admin is not logged In"

# ----

result = if logged_in? && admin?
  "Admin logged In"
else
  "Admin is not logged In"
end

# ----

class Book
  attr_accessor :title

  def initialize(title:)
    @title = title
  end
end

class Library
  attr_accessor :books

  def initialize(books:)
    @books = books
  end

  def is_not_found(book)
    found = @books.include?(book)
    !found
  end
end

book1 = Book.new(title: "Ready Player One")
book2 = Book.new(title: "Mistborn")

books = [book1, book2]
library = Library.new(books: books)

if !library.is_not_found(book2)
  puts "#{book2.title} is in the library"
end

# ----

class Book
  attr_accessor :title

  def initialize(title:)
    @title = title
  end
end

class Library
  attr_accessor :books

  def initialize(books:)
    @books = books
  end

  def is_found(book)
    @books.include?(book)
  end
end

book1 = Book.new(title: "Ready Player One")
book2 = Book.new(title: "Mistborn")

books = [book1, book2]
library = Library.new(books: books)

if library.is_found(book2)
  puts "#{book2.title} is in the library"
end

# ----

class Order
  attr_reader :items, :paid

  def initialize(items:, paid:)
    @items = items
    @paid = paid
  end

  # Explicit predicate for readability
  def paid?
    !!@paid
  end
end

# ----

paid = "yes"

puts !paid
# => false

puts !!paid
# => true

# ----

name = "Carleton"

if name
  puts "My first name is #{name}"
end

# ----

last_name = nil

if last_name
  puts "My last name is #{last_name}"
end

# ----

# Truthy Values
true
0
20
""
"false"
[]
[3, 4, 5]
{}
{ first: "one" }

# Falsey Values
nil
false

# ----

if !order.backorder? && order.paid?
  shipment = Shipment.create(order: order)
  shipment.send
end

# ----

class User
  attr_accessor :type

  def initialize(type)
    @type = type
  end
end

first_user = User.new(:admin)
second_user = User.new(:customer)

is_admin = first_user.type == :admin and second_user.type == :admin

puts "Both users are admins? #{is_admin}"
# => Both users are admins? true

# ----

is_admin = (first_user.type == :admin)
and second_user.type == :admin

# ----

class User
  attr_accessor :type

  def initialize(type)
    @type = type
  end
end

first_user = User.new(:admin)
second_user = User.new(:customer)

is_admin = first_user.type == :admin && second_user.type == :admin

puts "Both users are admins? #{is_admin}"
# => Both users are admins? false

# ----

is_admin = first_user.type == :admin && second_user.type == :admin

puts is_admin

# ----

user = User.new(:admin)

user.type == :admin and DailyReportMailer.report(user).deliver_now
