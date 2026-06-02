module PaymentProcessor
  def charge(amount:)
    raise NotImplementedError, "charge must be implemented by #{self.class.name}"
  end
end

# ----

class StripeProcessor
  include PaymentProcessor

  def initialize(api_key:, api_secret:)
    @api_key = api_key
    @api_secret = api_secret
  end

  def charge(amount:)
    # … call stripe api …
  end
end

class PayPalProcessor
  include PaymentProcessor

  def initialize(token:)
    @token = token
  end

  def charge(amount:)
    # … call paypal api …
  end
end

class SquareProcessor
  include PaymentProcessor

  def initialize(username:, password:)
    @username = username
    @password = password
  end

  def charge(amount:)
    # … call square api …
  end
end

# ----

class PaymentProcessorFactory
  def self.create(provider:, **options)
    case provider.to_sym
    when :stripe then StripeProcessor.new(**options)
    when :paypal then PayPalProcessor.new(**options)
    when :square then SquareProcessor.new(**options)
    else
      raise ArgumentError, "Unknown payment provider: #{provider}"
    end
  end
end

# ----

options = { api_key: "123_key", api_secret: "abc_secret" }
processor = PaymentProcessorFactory.create(provider: :stripe, **options)
processor.charge(amount: 100)

# ----

def calculate_state_taxes(amount:, state:)
  if state == :ca
    amount * 0.061
  elsif state == :ny
    amount * 0.053
  elsif state == :va
    amount * 0.04
  end
end

# ----

module SalesTaxStrategy
  def calculate_tax(amount:)
    raise NotImplementedError, "#{self.class} must implement calculate_tax"
  end
end

# ----

class CASalesTaxStrategy
  include SalesTaxStrategy

  def calculate_tax(amount:)
    (amount * 0.08).round
  end
end

class SanMateoSalesTaxStrategy
  include SalesTaxStrategy

  def calculate_tax(amount:)
    (amount * 0.09).round
  end
end

class NoTaxStrategy
  include SalesTaxStrategy

  def calculate_tax(amount:)
    0
  end
end

# ----

class Purchase
  attr_accessor :amount, :tax_strategy

  def initialize(amount:, tax_strategy: NoTaxStrategy.new)
    @amount = amount
    @tax_strategy = tax_strategy
  end

  def total
    @amount + tax_strategy.calculate_tax(amount: @amount)
  end
end

purchase = Purchase.new(amount: 100, tax_strategy: CASalesTaxStrategy.new)
puts purchase.total

purchase.tax_strategy = SanMateoSalesTaxStrategy.new
puts purchase.total

# ----

module Observer
  def update(subject, *args)
    raise NotImplementedError, "#{self.class} must implement #update"
  end
end

# ----

class Subject
  def initialize
    @observers = []
  end

  def register(observer)
    @observers << observer unless @observers.include?(observer)
  end

  def deregister(observer)
    @observers.delete(observer)
  end

  def notify(*args)
    @observers.each { |o| o.update(self, *args) }
  end
end

# ----

class VideoChannelPublisher < Subject
  attr_reader :posts, :name

  def initialize(name:)
    super()
    @name = name
    @posts = []
  end

  def publish(new_post)
    @posts << new_post
    notify(new_post)
  end
end

# ----

class EmailNotifier
  include Observer

  def initialize(email)
    @email = email
  end

  def update(subject, post)
    puts "Sending email to #{@email} about '#{post.title}' from #{subject.name}"
  end
end

# ----

class SMSNotifier
  include Observer

  def initialize(phone)
    @phone = phone
  end

  def update(subject, post)
    puts "Sending SMS to #{@phone} about '#{post.title}' from #{subject.name}"
  end
end

# ----

Post = Struct.new(:title, :author, :link)

post = Post.new("Easy pizza!", "Joey", "http://apress.com/easy-pizza")

email = EmailNotifier.new("contact@apress.com")
sms = SMSNotifier.new("+15555551111")

video_channel = VideoChannelPublisher.new(name: "Easy Recipes")
video_channel.register(sms)
video_channel.register(email)

video_channel.publish(post)

# ----

class Product
  attr_accessor :name, :stock, :price
end

# ----

require "delegate"

class ProductListingDecorator < SimpleDelegator
  def initialize(product)
    super(product)
  end

  def display_name
    name.capitalize
  end

  def stock_status
    if stock.zero?
      "Out of stock"
    elsif stock < 5
      "Only #{stock} left!"
    else
      "In stock"
    end
  end
end

# ----

product = Product.new
product.name = "car"
product.price = 20000
product.stock = 3

product_listing = ProductListingDecorator.new(product)

puts product_listing.display_name
puts product_listing.stock_status
puts product_listing.price

# ----

class RedisCacheStore < ActiveSupport::Cache::Store
  def initialize(redis_client: nil, **options)
    super()
    @redis = redis_client || Redis.new(**options)
  end

  def write_entry(key, entry, **options)
    if entry.expires_at
      ttl = (entry.expires_at - Time.now).to_i
      @redis.set(key, serialize(entry), ex: ttl)
    else
      @redis.set(key, serialize(entry))
    end
    true
  end

  def read_entry(key, **options)
    data = @redis.get(key)
    data ? deserialize(data) : nil
  end

  def delete_entry(key)
    @redis.del(key) > 0
  end

  private

  def serialize(value)
    value.is_a?(String) ? value : value.to_json
  end

  def deserialize(data)
    JSON.parse(data)
  rescue JSON::ParserError
    data
  end
end

# ----

Rails.application.configure do
  config.cache_store = RedisCacheStore.new(
    redis_client: Redis.new(url: "redis://127.0.0.1:6379/1")
  )
end

# ----

class OutOfStockError < StandardError; end

class OrderFacade
  def initialize(order_repo:, inventory:, tax_calc:, payment_gateway:, notifier:)
    @order_repo = order_repo
    @inventory = inventory
    @tax_calc = tax_calc
    @payment_gateway = payment_gateway
    @notifier = notifier
  end

  def place(order_id:, customer:, payment_details:)
    order = @order_repo.find(order_id)
    raise OutOfStockError, "Out of stock" unless @inventory.in_stock?(order)

    total = @tax_calc.total(order)
    charge = @payment_gateway.charge(total, payment_details)

    order.update(status: :paid, charge_id: charge.id)
    @notifier.send_order_confirmation(customer, order)

    order
  end
end

# ----

order_facade = OrderFacade.new(
  order_repo: Order,
  inventory: Inventory,
  tax_calc: SalesTaxCalc.new,
  payment_gateway: StripeGateway.new,
  notifier: OrderMailer.new
)

order = order_facade.place(
  order_id: "123_ABC",
  customer: current_customer,
  payment_details: PaymentDetails.new(cc: "1234")
)

# ----

class Command
  def execute
    raise NotImplementedError, "#{self.class.name} must implement #execute"
  end

  def undo
    raise NotImplementedError, "#{self.class.name} must implement #undo"
  end
end

# ----

class AddShapeCommand < Command
  def initialize(canvas, shape)
    @canvas = canvas
    @shape = shape
  end

  def execute
    @canvas.add(@shape)
  end

  def undo
    @canvas.delete(@shape)
  end
end

class DeleteShapeCommand < Command
  def initialize(canvas, shape)
    @canvas = canvas
    @shape = shape
  end

  def execute
    @canvas.delete(@shape)
  end

  def undo
    @canvas.add(@shape)
  end
end

# ----

class Canvas
  def initialize
    @shapes = []
  end

  def add(shape)
    @shapes << shape
  end

  def delete(shape)
    @shapes.delete(shape)
  end
end

# ----

class CommandController
  def initialize
    @undo_stack = []
    @redo_stack = []
  end

  def perform(command:)
    command.execute
    record(command)
  end

  def undo
    return unless (command = @undo_stack.pop)

    command.undo
    @redo_stack.push(command)
  end

  def redo
    return unless (command = @redo_stack.pop)

    command.execute
    @undo_stack.push(command)
  end

  private

  def record(command)
    @undo_stack.push(command)
    @redo_stack.clear
  end
end

# ----

canvas = Canvas.new
controller = CommandController.new

add_circle = AddShapeCommand.new(canvas, :circle)
controller.perform(command: add_circle)

delete_circle = DeleteShapeCommand.new(canvas, :circle)
controller.perform(command: delete_circle)

controller.undo
controller.redo

# ----

class MusicPlaylist
  include Enumerable

  def initialize(*songs)
    @songs = songs
  end

  def each(&block)
    @songs.each(&block)
  end
end

playlist = MusicPlaylist.new("No Way Back", "Hold On", "This City Made Us")
playlist.each { |track| puts "Now playing: #{track}" }
