class BankAccount
  def initialize(number)
    @number = number
    service = ExternalBankService.new
    @balances = service.load_balances(@number)
    @transactions = service.sync_transactions
  end
end

bank_account = BankAccount.new("1234")

# ----

class BankAccount
  def initialize(number)
    @number = number
  end

  def load!
    service = ExternalBankService.new
    @balances = service.load_balances(@number)
    @transactions = service.sync_transactions
  end
end

bank_account = BankAccount.new("1234")
bank_account.load!

# ----

class BankAccount
  def initialize(balances:, transactions:)
    @balances = balances
    @transactions = transactions
  end
end

class BankAccountLoader
  def initialize(account_numbers:, service: ExternalBankService.new)
    @account_numbers = account_numbers
    @service = service
  end

  def fetch
    @account_numbers.map do |number|
      balances     = @service.load_balances(number)
      transactions = @service.sync_transactions

      BankAccount.new(
        balances: balances,
        transactions: transactions
      )
    end
  end
end

loader = BankAccountLoader.new(account_numbers: ["1234", "4321"])
bank_accounts = loader.fetch

# ----

class BankAccount
  def initialize(number:)
    raise ArgumentError, 'number cannot be nil' if number.nil?

    @number = number
  end
end

# ----

class Property
  def initialize(street:, street2:, city:, state:, zipcode:)
    @street = street
    @street2 = street2
    @city = city
    @state = state
    @zipcode = zipcode
  end
end

# ----

class Address
  def initialize(street:, street2:, city:, state:, zipcode:)
    @street = street
    @street2 = street2
    @city = city
    @state = state
    @zipcode = zipcode
  end
end

class Property
  def initialize(address:)
    @address = address
  end
end

# ----

class Car
  def initialize(year:, make:, model:)
    @year = year
    @make = make
    @model = model
  end
end

def create_car(make:, model:)
  current_year = Time.now.year
  Car.new(year: current_year, make: make, model: model)
end

car = create_car(make: 'Nissan', model: 'Altima')

# ----

class Car
  attr_reader :year, :make, :model

  def initialize(year:, make:, model:)
    @year = year
    @make = make
    @model = model
  end

  class << self
    def create(make:, model:, year: Time.now.year)
      new(year: year, make: make, model: model)
    end
  end
end

car = Car.create(make: 'nissan', model: 'altima')

# ----

require 'date'

class WelcomeMailer
  def self.deliver(email)
    # … send welcome email…
  end
end

class User
  attr_accessor :email, :subscription_expired_at

  def initialize(email)
    @email = email
    @subscription_expired_at = DateTime.now
  end

  def login
    puts "Logging #{@email} in..."
  end
end

class UserSetup
  def start_trial!(user)
    user.subscription_expired_at = DateTime.now + 30
  end

  def deliver_welcome_email(user)
    WelcomeMailer.deliver(user.email)
  end

  def login(user)
    user.login
  end
end

user = User.new('test@tester.com')
user_setup = UserSetup.new
user_setup.start_trial!(user)
user_setup.deliver_welcome_email(user)
user_setup.login(user)

# ----

require 'date'

class WelcomeMailer
  def self.deliver(email)
    # … send welcome email…
  end
end

class User
  attr_accessor :email, :subscription_expired_at

  def initialize(email)
    @email = email
    @subscription_expired_at = DateTime.now
  end

  def login
    puts "Logging #{@email} in..."
  end
end

class UserSetup
  def initialize(user)
    @user = user
  end

  def start_trial!
    @user.subscription_expired_at = DateTime.now + 30
  end

  def deliver_welcome_email
    WelcomeMailer.deliver(@user.email)
  end

  def login
    @user.login
  end
end

user = User.new('test@tester.com')
user_setup = UserSetup.new(user)
user_setup.start_trial!
user_setup.deliver_welcome_email
user_setup.login

# ----

class BankAccount
  def initialize(starting_balance)
    @balance = starting_balance
  end

  def display_balance
    format_for_display
  end

  def format_for_display
    "Account Balance: #{@balance}"
  end
end

# ----

class BankAccount
  def initialize(starting_balance)
    @balance = starting_balance
  end

  def display_balance
    format_for_display
  end

  private

  def format_for_display
    "Account Balance: #{@balance}"
  end
end

# ----

class AudioPlayer
  def play_song(song_path)
    song = load_song(song_path)
    determine_output_device
    start(song)
  end

  private

  def determine_output_device
    # Figure out which audio output device to use
  end

  def start(song)
    # Start playing the song
  end

  def load_song(path)
    # Load the song from the specified path
  end
end

# ----

class AudioPlayer
  def play_song(song_path)
    song = load_song(song_path)
    determine_output_device
    start(song)
  end

  private

  def load_song(path)
    # Load the song from the specified path
  end

  def determine_output_device
    # Figure out which audio output device to use
  end

  def start(song)
    # Start playing the song
  end
end

# ----

class CheckingAccount
  def initialize(balance:, interest_rate:)
    @balance = balance
    @interest_rate = interest_rate
  end

  def add_to_balance(amount:)
    @balance += amount
  end

  def apply_interest
    @balance += calculate_interest
  end

  private

  def calculate_interest
    @balance * @interest_rate
  end
end

# ----

module InterestBearing
  def calculate_interest(balance, rate)
    balance * rate
  end
end

class CheckingAccount
  include InterestBearing

  def initialize(balance:, interest_rate:)
    @balance = balance
    @interest_rate = interest_rate
  end

  def add_to_balance(amount)
    @balance += amount
  end

  def apply_interest
    @balance += calculate_interest(@balance, @interest_rate)
  end
end

# ----

class LibraryItem
  attr_accessor :title
end

class PublishedItem < LibraryItem
  attr_accessor :isbn, :author
end

class PrintItem < PublishedItem
  attr_accessor :binding_type
end

class Book < PrintItem
end

class YoungAdultBook < Book
end

# ----

class LibraryItem
  attr_accessor :title, :isbn, :author
end

class PrintItem < LibraryItem
  attr_accessor :binding_type
end

class DigitalItem < LibraryItem
  attr_accessor :file_format
end

class Book < PrintItem
  attr_accessor :genre
end

class EBook < DigitalItem
  attr_accessor :genre
end

# ----

class Notification
  def initialize(message)
    @message = message
  end

  def deliver
    raise NotImplementedError, "Subclasses must implement this method"
  end
end

class EmailNotification < Notification
  def initialize(message, email)
    super(message)
    @email = email
  end

  def deliver
    # … send email notification …
  end
end

class SMSNotification < Notification
  def initialize(message, phone_number)
    super(message)
    @phone_number = phone_number
  end

  def deliver
    SMS.notify(@phone_number, @message).deliver
  end
end

# ----

class Notification
  def initialize(notifiers)
    @notifiers = notifiers
  end

  def deliver(message)
    @notifiers.each { |notifier| notifier.deliver(message) }
  end
end

class EmailNotifier
  def initialize(email)
    @email = email
  end

  def deliver(message)
    # … send email notification …
  end
end

class SMSNotifier
  def initialize(phone_number)
    @phone_number = phone_number
  end

  def deliver(message)
    SMS.notify(@phone_number, message).deliver
  end
end

email_notifier = EmailNotifier.new("contact@apress.com")
sms_notifier = SMSNotifier.new("555-555-5555")
notification = Notification.new([email_notifier, sms_notifier])

message = "You received a special deal!"
notification.deliver(message)
