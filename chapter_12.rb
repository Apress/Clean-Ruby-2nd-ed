raise ArgumentError, "id must be present"

raise MyCustomError.new(type: :error, message: "this is my error")

# ----
begin
  a = 0
  b = 3
  c = b / a
rescue ZeroDivisionError => e
  puts "Operation Failed: #{e.message}"
end

# ----
begin
  a = 0
  b = 3
  c = b / a
rescue ZeroDivisionError => e
  puts "Operation Failed: #{e.message}"
rescue NoMethodError => e
  puts "You called a method that doesn’t exist!"
end

# ----
class InsufficientAmountError < StandardError; end

# ----
MINIMUM_AMOUNT = 100

def convert_currency(from:, to:, amount:)
  if amount < MINIMUM_AMOUNT
    raise InsufficientAmountError,
          "#{amount} is less than minimum (#{MINIMUM_AMOUNT}) required"
  end

  puts "Converting #{amount} #{from} -> #{to}"
end

# ----
begin
  convert_currency(from: :usd, to: :eur, amount: 150)
  convert_currency(from: :usd, to: :eur, amount: 50)
rescue InsufficientAmountError
  puts "Conversion failed. Request a larger amount and try again"
end

# ----
class OrderPendingError < StandardError; end
class OrderProcessingError < StandardError; end
class OrderCancelledError < StandardError; end
class InvalidOrderStatusError < StandardError; end

# ----
def send_tracking_number(order)
  case order.status
  when "pending"
    raise OrderPendingError
  when "processing"
    raise OrderProcessingError
  when "completed"
    puts "Sending email with tracking number for #{order.id}"
  when "cancelled"
    raise OrderCancelledError
  else
    raise InvalidOrderStatusError, "Invalid order status: #{order.status}"
  end
end

# ----
Order = Data.define(:id, :status)

order = Order.new(id: "123_id", status: "cancelled")

begin
  send_tracking_number(order)
rescue OrderPendingError
  puts "Order pending. No tracking number yet."
rescue OrderProcessingError
  puts "Order processing. Try again later."
rescue OrderCancelledError
  puts "Order was cancelled. No tracking number available."
rescue InvalidOrderStatusError => e
  puts e.message
end

# ----
def send_tracking_number(order)
  unless %w[pending processing completed cancelled].include?(order.status)
    raise InvalidOrderStatusError, "Invalid order status: #{order.status}"
  end

  return false unless order.status == "completed"

  # ... send the email ...
  true
end

# ----
Order = Data.define(:id, :status)

order = Order.new(id: "123_id", status: "cancelled")

begin
  success = send_tracking_number(order)

  message =
    if success
      "Sent email with tracking number for #{order.id}."
    else
      "Unable to send tracking number. Order status: #{order.status}."
    end

  puts message
rescue InvalidOrderStatusError => e
  puts "Something went wrong: #{e.message}"
end

# ----
class InsufficientFundsError < StandardError
  def initialize(account:, requested:)
    @account = account
    @requested = requested
    super("#{account.id} does not have the $#{requested}")
  end
end

# ----
class BankAccount
  def withdrawal(account:, amount:)
    unless account.balance >= amount
      raise InsufficientFundsError.new(account: account, requested: amount)
    end

    # ... perform withdrawal ...
  end
end

# ----
begin
  account = BankAccount.find("id_123")
  account.withdrawal(account: account, amount: 1000)
rescue InsufficientFundsError => e
  notify_user(error: e)
end

# ----
def create_blog_post(account:, date:, content:)
  raise ArgumentError, "account must be present" if account.nil?
  raise TypeError, "date must be a Time" unless date.is_a?(Time)

  retries = 0
  max_retries = 3

  begin
    Post.create(account: account, date: date, content: content)
  rescue ActiveRecord::ConnectionNotEstablished
    retries += 1

    if retries < max_retries
      sleep(retries)
      retry
    else
      raise
    end
  end
end
