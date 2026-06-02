def average(numbers)
  return nil if numbers.empty?

  numbers.sum.to_f / numbers.count
end

# ----

def p?(a)
  b = false
  return false if a < 2

  b = false
  temp = 2

  while temp < a
    if a % temp == 0
      b = true
      break
    else
      temp += 1
    end
  end

  b == false
end

# ----

def prime?(number)
  return false if number < 2

  (2..Math.sqrt(number)).none? { |divisor| number % divisor == 0 }
end

# ----

def greeting
  "Hello"
end

# ----

def greeting(name)
  "Hello #{name.to_s}"
end

# ----

"Hello "

# ----

def greeting(name)
  "Hello #{name.to_s}".rstrip
end

# ----

greeting("Jane is learning Ruby")
# => "Hello Jane is learning Ruby"

# ----

def greeting(name)
  first_word = name.to_s.split.first
  "Hello #{first_word}".rstrip
end

# ----

["Jane", "is", "learning", "Ruby"]

# ----

"Hello Jane"

# ----

def start_game(num_players, start_score, number_of_rounds, score_to_win, network_game)
  raise ArgumentError, "Too many players!" if network_game && num_players > 32
  raise ArgumentError, "Start score is too low!" if start_score < 0
  raise ArgumentError, "Not enough rounds!" if number_of_rounds <= 0
  raise ArgumentError, "The score to win is too low!" if score_to_win <= 0
  raise ArgumentError, "Network game must be true/false" unless [true, false].include?(network_game)

  players = Array.new(num_players) { start_score }
  current_round = 0
  winner = nil

  while current_round < number_of_rounds && winner.nil?
    players.each_with_index do |score, index|
      process_input(index)

      players[index] += determine_score(index)
      send_actions if network_game

      if players[index] >= score_to_win
        winner = index + 1
        break
      end
    end

    current_round += 1
  end

  if winner
    puts "Player #{winner} wins!"
  else
    puts "The game ended in a draw."
  end
end

# ----

class GameConfig
  attr_accessor :num_players, :start_score, :rounds, :score_to_win, :network_game

  def initialize(num_players, start_score, number_of_rounds, score_to_win, network_game)
    @num_players = num_players
    @start_score = start_score
    @rounds = number_of_rounds
    @score_to_win = score_to_win
    @network_game = network_game
  end

  def validate
    raise ArgumentError, "Too many players!" if @network_game && @num_players > 32
    raise ArgumentError, "Start score is too low!" if @start_score < 0
    raise ArgumentError, "Not enough rounds!" if @rounds <= 0
    raise ArgumentError, "The score to win is too low!" if @score_to_win <= 0
    raise ArgumentError, "Network game must be true/false" unless [true, false].include?(@network_game)
  end
end

# ----

def start_game(game_config)
  game_config.validate

  players = Array.new(game_config.num_players) { game_config.start_score }
  current_round = 0
  winner = nil

  while current_round < game_config.rounds && winner.nil?
    players.each_with_index do |score, player|
      process_input(player)
      players[player] += determine_score(player)
      update_server if game_config.network_game

      if players[player] >= game_config.score_to_win
        winner = player + 1
        break
      end
    end

    current_round += 1
  end

  if winner
    puts "Player #{winner} wins!"
  else
    puts "The game ended in a draw."
  end
end

# ----

class Game
  def initialize(config)
    @config = config
    @players = []
    @winner = nil
    @current_round = 0
  end

  def play
    validate_config
    setup_game

    while @current_round < @config.rounds && @winner.nil?
      won_player = nil

      @players.each_with_index do |score, player|
        score = process_input(player)
        update_score(player, score)

        if game_won?(player)
          won_player = player
          break
        end

        update_server if @config.network_game
      end

      if won_player
        @winner = won_player + 1
        break
      end

      @current_round += 1
    end

    puts @winner.nil? ? "Draw!" : "Player #{@winner} wins!"
  end

  private

  def validate_config
    @config.validate
  end

  def setup_game
    @players = Array.new(@config.num_players) { @config.start_score }
    @current_round = 0
  end

  def process_input(player)
    # Implementation to get player input
    # Return the score increment for this player
  end

  def update_score(player, score)
    @players[player] += score
  end

  def game_won?(player)
    @players[player] >= @config.score_to_win
  end
end

# ----

player_count = 4
start_score = 0
score_to_win = 10
network_game = false
number_of_rounds = 3

config = GameConfig.new(
  player_count,
  start_score,
  number_of_rounds,
  score_to_win,
  network_game
)

game = Game.new(config)

game.play

# ----

def login(password, username)
  user = User.find_by(username: username)

  raise AuthenticationError, "User not found" if user.nil?

  if BCrypt::Password.new(user.password_digest) != password
    raise AuthenticationError, "Invalid credentials"
  end

  user
end

# ----

login(username, password)

# ----

def total(items, tax_rate = 0.04)
  total = items.sum
  total += total * tax_rate
end

# ----

total([10, 10, 10])
# => 31.2

# ----

total([10, 10, 10], 0.05)
# => 31.5

# ----

def login(username, password)
  user = User.find_by(username: username)

  raise AuthenticationError, "User not found" if user.nil?

  if BCrypt::Password.new(user.password_digest) != password
    raise AuthenticationError, "Invalid credentials"
  end

  user
end

# ----

def login(username:, password:)
  user = User.find_by(username: username)

  raise AuthenticationError, "User not found" if user.nil?

  if BCrypt::Password.new(user.password_digest) != password
    raise AuthenticationError, "Invalid credentials"
  end

  user
end

# ----

# The original positional arguments version
login("carleton", "cleanruby")

# The new keyword arguments version
login(username: "carleton", password: "cleanruby")

# ----

def greeting(name:, salutation: "Hello")
  "#{salutation}, #{name}"
end

# ----

greeting(name: "carleton")
greeting(name: "carleton", salutation: "Ciao")

# ----

def execute(sql:, db:, host:, username:, password:)
  # logic to run sql query
end

# ----

db_config = {
  db: "db1",
  host: "localhost",
  username: "user1",
  password: "123"
}

execute(sql: "SELECT * FROM users;", **db_config)

# ----

def add(a, b)
  a + b
end

# ----

# positional arguments
add(1, 2)

# keyword arguments
add(a: 1, b: 2)

# ----

class User
  attr_accessor :id, :name

  def initialize(id, name)
    @id = id
    @name = name
  end
end

def find_by_name(users, name)
  users.find do |user|
    user.name == name
  end

  return { message: "Unable to find user with name #{name}" }
end

# ----

users = []
users << User.new(1, "Alice")
users << User.new(2, "Bentley")

user = find_by_name(users, "Bentley")

if user.is_a?(Hash) && !user[:message].nil?
  puts user[:message]
else
  puts user.id
end

# ----

def find_by_name(users, name)
  users.each do |user|
    return user if user.name == name
  end
end

users = []
users << User.new(1, "Alice")
users << User.new(2, "Joe")

user = find_by_name(users, "Jane")

if user.nil?
  puts "No user found"
else
  puts user.id
end

# ----

def delete(items, id)
  items.delete_if { |item| item.id == id }
  items
end

# ----

Item = Data.define(:id)

items = [Item.new("123"), Item.new("321")]
new_items = delete(items, "123")

puts new_items
# => #<data Item id="321">

# ----

delete("not an array", "id_123")
# => undefined method `delete_if' for "not an array":String

delete(nil, nil)
# => undefined method `delete_if' for nil:NilClass

# ----

def delete(items, id)
  raise ArgumentError, "items must be an Array" unless items.is_a?(Array)

  if items.any? { |item| !item.respond_to?(:id) }
    raise ArgumentError, "items must respond_to id"
  end

  items.delete_if { |item| item.id == id }
  items
end

# ----

delete("not an array", "id_123")
# => items must be an Array (ArgumentError)

delete([1, 2, 3], "123")
# => items must respond_to id (ArgumentError)

# ----

def delete(items, id)
  items = Array(items)
  return nil if items.any? { |item| !item.respond_to?(:id) }

  items.delete_if { |item| item.id == id }
  items
end

# ----

new_items = delete("not an array", "id_123")
# => nil

new_items = delete([1, 2, 3], "123")
# => nil

# ----

# Too long example
def create_user(first_name, last_name)
  if first_name.nil? || first_name.empty?
    raise ArgumentError, "first_name is required"
  end

  if last_name.nil? || last_name.empty?
    raise ArgumentError, "last_name is required"
  end

  User.create(
    first_name: first_name,
    last_name: last_name
  )
end

# ----

# Shorter example
def create_user(first_name, last_name)
  validate_name(first_name, last_name)

  User.create(
    first_name: first_name,
    last_name: last_name
  )
end

def validate_name(first_name, last_name)
  if first_name.nil? || first_name.empty?
    raise ArgumentError, "first_name is required"
  end

  if last_name.nil? || last_name.empty?
    raise ArgumentError, "last_name is required"
  end
end

# ----

# Multiple Lines
def qualified_users
  active_users = User.where(active: true)
  qualified_users = active_users.select(&:qualified?)
  qualified_users.sort(&:last_login)
end

# ----

# Single Line
def qualified_users
  User.where(active: true).select(&:qualified?).sort(&:last_login)
end

# ----

# Chained multiline version
def qualified_users
  User.where(active: true)
      .select(&:qualified?)
      .sort(&:last_login)
end

# ----

def create_stripe_customer(email:, name:)
  url = URI("https://api.stripe.com/v1/accounts")
  http = Net::HTTP.new(url.host, url.port)
  request = Net::HTTP::Get.new(url)
  response = http.request(request)

  if response.code == "200"
    account_data = JSON.parse(response.body)

    customer = Stripe::Customer.create(
      {
        email: email,
        name: name,
        source: "clean_ruby #{account_data['id']}"
      }
    )
  end
end

# ----

class Book
  attr_reader :title, :isbn

  def initialize(title:, isbn:)
    @title = title
    @isbn = isbn
  end
end

class Library
  def initialize(books:)
    @books = books
  end

  def print_catalog
    @books.each do |book|
      puts "Title: #{book.title}, ISBN: #{book.isbn}"
    end
  end
end

# ----

class Book
  attr_reader :title, :isbn

  def initialize(title:, isbn:)
    @title = title
    @isbn = isbn
  end

  def to_s
    "Title: #{title}, ISBN: #{isbn}"
  end
end

class Library
  def initialize(books:)
    @books = books
  end

  def print_catalog
    @books.each do |book|
      puts book
    end
  end
end

# ----

def change_role(user_id, new_role)
  # find a user by id
  user = User.find(user_id)

  # check that current role does not equal the new role
  if user.role != new_role
    # assign new role to the user
    user.role = new_role
  end

  # end of method
end

# ----

def change_role(user_id, new_role)
  user = User.find(user_id)

  if user.role != new_role
    user.role = new_role
  end
end

# ----

def change_role(user_id, new_role)
  user = User.find(user_id)

  role_service = RoleService.new(user)

  # Roles cannot be downgraded so the role service will
  # return nil if the new role is 'less' than the
  # current role
  return unless role_service.can_assign(new_role)

  if user.role != new_role
    user.role = new_role
  end
end

# ----

return unless role_service.can_assign(new_role)

# ----

def fullname(first_name, last_name)
  # Confirm last_name is not blank or nil
  "#{first_name} #{last_name}".strip
end

# ----

def accounts_from_file(file_path)
  # read lines from file
  file = File.new(file_path)
  lines = file.readlines

  # Create an account for each line
  accounts = lines.map do |line|
    # Split name and email
    account_info = line.split(",")
    name = account_info[0]
    email = account_info[1]

    # Create an account using the split data
    Account.create(name: name, email: email)
  end
end

# ----

def accounts_from_file(file_path)
  lines = read_file(file_path)
  create_accounts(lines)
end

def read_file(file_path)
  file = File.new(file_path)
  file.readlines
end

def create_accounts(lines)
  accounts = lines.map do |line|
    account_params = account_params_from_line(line)
    Account.create(account_params)
  end
end

def account_params_from_line(line)
  account_info = line.split(",")
  { name: account_info[0], email: account_info[1] }
end

# ----

MAX_PROMO_RATE = 5

def send_promo_email(user)
  if user.email.present?
    if user.promos_sent < MAX_PROMO_RATE
      UserMailer.promo_email(user).deliver
    end
  end
end

# ----

MAX_PROMO_RATE = 5

def send_promo_email(user)
  if can_send?(user)
    UserMailer.promo_email(user).deliver
  end
end

def can_send?(user)
  user.email.present? && user.promos_sent < MAX_PROMO_RATE
end
