# Example of Hungarian notation in C
int iUserId = 1;

# ----

def current_user(id)
  User.find(id)
end

# ----

def parse_response(method, body, format)
  # parsing logic
end

# ----

class HTTPResponse
  attr_reader :method, :body, :format

  def initialize(method, body, format)
    @method = method
    @body = body
    @format = format
  end
end

# ----

def parse_response(http_response)
  # parsing logic
end

# ----

iUserId = 123
# … bunch of code ….
iUserId = "123a"

# ----

# All words capitalized. Good for public properties.
int UserId = 1;

# Capitalize starting with the second word. Good for local or private variables.
int userId = 1;

# ----

userProfilePictureUrl = "https://apress.com/image1.jpg"

# ----

user_profile_picture_url = "https://apress.com/image1.jpg"

# ----

# Not great
user = 'bob'

# Better
name = 'bob'

# Best example
first_name = 'bob'

# ----

# Vague example
start_data = { players: 4, score_to_win: 5 }

# ----

# Good example
game_config = { players: 4, score_to_win: 5 }

# ----

account_with_notification_settings_and_plan_details = {
  id: 12345,
  username: "ice-cream-sandwich",
  locale: :en,
  email_notifications: true,
  text_notification: false,
  basic_plan: true,
  premium_plan: false
}

# ----

account = {
  id: 12345,
  username: "ice-cream-sandwich",
  locale: :en,
}

notifications = {
  email: true,
  text: false,
}

plan = {
  basic: true,
  premium: false
}

# ----

class Account
  attr_accessor :id, :username, :locale
  attr_reader :notifications, :plan

  def initialize(id, username, locale)
    @id = id
    @username = username
    @locale = locale
  end
end

class Notifications
  attr_accessor :email, :text

  def initialize(email, text)
    @text = text
    @email = email
  end
end

class Plan
  attr_accessor :basic, :premium

  def initialize(basic, premium)
    @basic = basic
    @premium = premium
  end
end

# ----

plan = Plan.new(true, false)
notifications = Notifications.new(true, false)

account = Account.new(12345, "ice-cream-sandwich", :en)
account.plan = plan
account.notifications = notifications

# ----

# Bad example
new_purchase_final_sale_total_in_dollars = 300

# Good example
sale_total = 300

# ----

UserManager
ProfileData
AddressInfo
CarList
TempProduct
StoreObj
TimeoutValue

# ----

# Bad example
class PlayerManager
  def spawn(player_id)
    @players << Player.new(player_id)
  end
end

player_manager = PlayerManager.new
player_manager.spawn(1)

# ----

# Good example
class PlayerSpawner
  def spawn(player_id)
    @players << Player.new(player_id)
  end
end

player_spawner = PlayerSpawner.new
player_spawner.spawn(1)

# ----

class Score
  def increase(points)
    @score += points
  end

  def decrease(amount)
    @score -= amount
  end
end

# ----

# Bad example
score_and_player_count = { score: 100, player_count: 2 }

# Good example
score = 100
player_count = 2

# ----

# Bad example
year_1985 = '1985'

# Good example
start_of_grunge = '1985'

# ----

class Account
  def initialize(customer)
    @customer = customer
  end

  # Bad method
  def money(amount)
    @customer.balance -= amount
    # … call the billing system …
  end
end

# ----

class Account
  def initialize(customer)
    @customer = customer
  end

  # Good method
  def pay_bill(amount)
    @customer.balance -= amount
    # … call the billing system …
  end
end

# ----

# Bad Example
account = Account.new(current_user)
account.money(100)

# Good Example
account = Account.new(current_user)
account.pay_bill(100)

# ----

class Invoice
  def initialize(account_id)
    @account_id = account_id
  end

  def account_id=(value)
    @account_id = value
  end

  def account_id
    @account_id
  end
end

# ----

invoice = Invoice.new(123)
puts invoice.account_id
# => 123

invoice.account_id = 321
puts invoice.account_id
# => 321

# ----

def equal?(a, b)
  a == b
end

# ----

if equal?('test', 'test')
  puts 'these values are equal'
end

# ----

# We pre-pended the word is to the method name
if is_equal('test', 'test')
  puts 'these values are equal'
end

# ----

names = ["Mattz", "Carleton", "Uncle Bob"]

sorted_names = names.sort
puts sorted_names
# => ["Carleton", "Mattz", "Uncle Bob"]

puts names
# => ["Mattz", "Carleton", "Uncle Bob"]

names.sort!
puts names
# => ["Carleton", "Mattz", "Uncle Bob"]

# ----

class User
  attr_accessor :friends

  def remove_friend!(friend)
    @friends.delete(friend)
  end
end

# ----

class UsersController
  def create
    user = User.create(safe_params)
    add_coins_to_new_user(user)
    email_new_user_welcome(user)
  end

  private

  def add_coins_to_new_user(user)
    user.coins += 100
  end

  def send_welcome_email_to_new_user(user)
    WelcomeMailer.with(email: user.email).welcome_email.deliver_now
  end

  def safe_params
    params.require(:user).permit(:email, :password)
  end
end

# ----

class UserSetup
  def initialize(user)
    @user = user
  end

  def perform
    add_coins
    send_welcome
  end

  private

  def add_coins
    @user.coins += 100
  end

  def send_welcome
    WelcomeMailer.send(user.email)
  end
end

# ----

class UsersController
  def create
    user = User.create(safe_params)
    user_setup = UserSetup.new(user)
    user_setup.perform
  end

  def safe_params
    params.require(:user).permit(:email, :password)
  end
end

# ----

Order = Struct.new(:id, :subtotal)

def final_total(order, tax: 0.04)
  tax_amount = order.subtotal * tax
  discount = order.subtotal > 50 ? 10 : 0

  order.subtotal + tax_amount - discount
end

order = Order.new("321", 65)
final_total(order)

# ----

class OrderTotalCalculator
  # Calculation constants
  TAX_RATE = 0.04
  DISCOUNT_THRESHOLD = 50
  DISCOUNT_PERCENTAGE = 10

  def initialize(order:)
    @order = order
  end

  def total
    @order.subtotal + tax - discount
  end

  private

  def tax
    @order.subtotal * TAX_RATE
  end

  def discount
    if @order.subtotal > DISCOUNT_THRESHOLD
      DISCOUNT_PERCENTAGE
    else
      0
    end
  end
end

order = Order.new("321", 65)
calculator = OrderTotalCalculator.new(order: order)
calculator.total

# ----

class MyMath
  def add(a, b)
    a + b
  end

  def subtract(a, b)
    a - b
  end
end

math = Math.new
sum = math.add(2, 2)

# ----

module MyMath
  def add(a, b)
    a + b
  end

  def subtract(a, b)
    a - b
  end
end

class CashRegister
  include Math

  def calculate_change(total_cost, amount_paid)
    subtract(amount_paid, total_cost)
  end
end
