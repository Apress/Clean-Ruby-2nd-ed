class PhoneNumber
  def self.format(number)
    digits = number.gsub(/\D/, '')

    area = digits[0, 3]
    prefix = digits[3, 3]
    line = digits[6, 4]

    "(#{area}) #{prefix}-#{line}"
  end
end

# ----

RSpec.describe PhoneNumber do
  describe '.format' do
    it 'formats a plain 10-digit string' do
      expect(described_class.format('1115555555')).to eq('(111) 555-5555')
    end

    it 'formats a string that contains dashes' do
      expect(described_class.format('111-555-5555')).to eq('(111) 555-5555')
    end
  end
end

# ----

RSpec.describe PhoneNumber do
  describe '.format' do
    it 'formats a 10-digit string' do
      expect(described_class.format('1115555555')).to eq('(111) 555-5555')
    end

    it 'formats a string that contains dashes' do
      expect(described_class.format('111-555-5555')).to eq('(111) 555-5555')
    end
  end

  describe '.valid?' do
    it 'returns true if it is a 10-digit number' do
      expect(described_class.valid?('4155551234')).to be true
    end

    it 'returns true if is a number with hyphens' do
      expect(described_class.valid?('415-555-1234')).to be true
    end

    it 'returns false if too few digits' do
      expect(described_class.valid?('5551234')).to be false
    end

    it 'returns false if too many digits' do
      expect(described_class.valid?('12345678901')).to be false
    end

    it 'returns false if non-numeric' do
      expect(described_class.valid?('abc-def-ghij')).to be false
    end
  end
end

# ----

class PhoneNumber
  def self.format(number)
    digits = clean(number)

    area = digits[0, 3]
    prefix = digits[3, 3]
    line = digits[6, 4]

    "(#{area}) #{prefix}-#{line}"
  end

  def self.valid?(number)
    clean(number).length == 10
  end

  def self.clean(value)
    value.gsub(/\D/, '')
  end

  private_class_method :clean
end

# ----

class Address
  attr_accessor :street, :zip

  def initialize(street:, zip:)
    @street = street
    @zip = zip
  end
end

address1 = Address.new(street: "123 Street", zip: 12345)
address2 = Address.new(street: "321 Street", zip: nil)

def prep(addresses:)
  addresses.reject { |address| address.zip.nil? }
           .sort_by { |address| address.zip }
end

addresses = prep(addresses: [address1, address2])

# ----

def prep(addresses:)
  addresses.reject { |address| address.zip.nil? }
           .sort_by { |address| address.zip }
end

# ----

Address = Data.define(:street, :zip)

address1 = Address.new(street: "123 Street", zip: 12345)
address2 = Address.new(street: "321 Street", zip: nil)

def prepare(addresses:)
  addresses.select { |address| address.zip }
           .sort_by(&:zip)
end

addresses = prepare(addresses: [address1, address2])

# ----

Address = Data.define(:street, :zip) do
  def with_zip?
    !zip.nil?
  end
end

def prepare(addresses:)
  addresses
    .select(&:with_zip?)
    .sort_by(&:zip)
end

# ----

Item = Data.define(:price, :quantity)

class Order
  attr_reader :items, :tax_rate

  def initialize(items:, tax_rate:)
    @items = items
    @tax_rate = tax_rate
  end

  def subtotal
    items.sum { |item| item.price * item.quantity }
  end

  def tax
    subtotal * tax_rate
  end

  def total
    subtotal + tax
  end
end

class Receipt
  def initialize(order:)
    @order = order
  end

  def to_s
    "Subtotal: $#{@order.subtotal}, Tax: $#{@order.tax}, Total: $#{@order.total}"
  end
end

# ----

items = [
  Item.new(price: 10, quantity: 2),
  Item.new(price: 5, quantity: 5)
]

order = Order.new(items: items, tax_rate: 0.04)
receipt = Receipt.new(order: order)

puts "Order received: #{receipt}"

# ----

def calculate_total(order)
  subtotal = order.items.sum { |item| item.price * item.quantity }

  discount = if subtotal > 100
    subtotal * 0.1
  else
    0
  end

  tax = (subtotal - discount) * 0.2

  subtotal - discount + tax
end

# ----

def subtotal(order)
  order.items.sum { |item| item.price * item.quantity }
end

def discount(subtotal)
  subtotal > 100 ? subtotal * 0.1 : 0
end

def tax(amount)
  amount * 0.2
end

def calculate_total(order)
  subtotal_value = subtotal(order)
  discount_value = discount(subtotal_value)
  tax_value = tax(subtotal_value - discount_value)

  subtotal_value - discount_value + tax_value
end

# ----

class User < ApplicationRecord
  def trial_user?
    trial_end_date < Date.today
  end
end

# ----

class User < ApplicationRecord
  def trial?
    trial_end_date < Date.today
  end

  def grace_period?
    trial_end_date + 7.days > Date.today
  end

  def upgrade(plan_type)
    # Logic to upgrade plan
  end
end

# ----

class User < ApplicationRecord
end

class Subscription
  def initialize(user)
    @user = user
  end

  def trial?
    @user.trial_end_date < Date.today
  end
end
