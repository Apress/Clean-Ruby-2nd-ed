class Car
  attr_accessor :make, :model
end

car = Car.new
car.make = "Subaru"
car.model = "Forester"

puts "#{car.make} #{car.model}"
# => Subaru Forester

# ----


class Car
  def make
    @make
  end

  def make=(value)
    @make = value
  end

  def model
    @model
  end

  def model=(value)
    @model = value
  end
end

# ----

class Order
  attr_accessor :status

  def initialize
    @status = nil
  end

  [:paid, :shipped].each do |state|
    define_method("#{state}?") do
      status == state
    end

    define_method("#{state}!") do
      self.status = state
      Mailer.send_email(state)
      Logger.log(state)
    end
  end
end

# ----

class Order
  attr_accessor :status

  def initialize
    @status = nil
  end

  def paid?
    status == :paid
  end

  def shipped?
    status == :shipped
  end

  def paid!
    self.status = :paid
    Mailer.send_email(:paid)
    Logger.log(:paid)
  end

  def shipped!
    self.status = :shipped
    Mailer.send_email(:shipped)
    Logger.log(:shipped)
  end
end


# ----


class User
  def activate
    puts "Activate!"
  end
end

user = User.new
user.send(:activate)
# => Activate!

eval("user.activate")
# => Activate!

# ----

class Car
  %w[make model].each do |attr|
    define_method(attr) do
      instance_variable_get("@#{attr}")
    end
  end

  def initialize(make:, model:)
    @make = make
    @model = model
  end
end

car = Car.new(make: "Nissan", model: "Sentra")
puts car.make
# => Nissan


# ----


module Properties
  def define_properties(*attrs)
    attrs.each do |attr|
      define_method(attr) do
        instance_variable_get("@#{attr}")
      end
    end
  end
end

class Car
  extend Properties
  define_properties :make, :model

  def initialize(make:, model:)
    @make = make
    @model = model
  end
end

car = Car.new(make: "Nissan", model: "Sentra")
puts car.make
# => Nissan


# ----


class String
  def say_it
    "Sega!"
  end
end

"Sony".say_it
# => Sega!


# ----


module SegaString
  def say_it
    "Sega!"
  end
end

class String
  prepend SegaString
end

"Sony".say_it
# => Sega!


# ----


module SegaStringExtensions
  refine String do
    def say_it
      "Sega!"
    end
  end
end

using SegaStringExtensions

"Sony".say_it
# => Sega!


# ----


class User
  def method_missing(method_name, *args)
    if method_name.to_s.start_with?("find_by_")
      # ... db query logic …
    else
      super
    end
  end
end


# ----


class User
  def find_by_email(email)
    # ... db query logic …
  end

  def find_by_id(id)
    # ... db query logic …
  end
end


# ----


class User
  def find_by(field, value)
    # ... db query logic …
  end
end


# ----


class User
  [:email, :id].each do |field|
    define_method("find_by_#{field}") do |value|
      find_by(field, value)
    end
  end
end


# ----


user = User.new
user.respond_to?(:name)
# => false


# ----


class User
  def initialize(data)
    @data = data
  end

  def method_missing(method_name, *args, &block)
    if @data.key?(method_name)
      @data[method_name]
    else
      super
    end
  end

  def respond_to_missing?(method_name, include_private = false)
    @data.key?(method_name) || super
  end
end


# ----


user = User.new({age: 35})
user.respond_to?(:name)
# => true


# ----


class User
  def initialize(data)
    @data = data
  end

  def method_missing(method_name, *args)
    if @data.key?(method_name)
      @data[method_name]
    else
      super
    end
  end
end


# ----


class User
  def initialize(data)
    @data = data
  end

  [:name, :email].each do |attr|
    define_method(attr) do
      @data[attr]
    end
  end
end


# ----


def generate_methods(config)
  config.each do |name, body|
    define_method(name) do |*args, &blk|
      body.call(*args, &blk)
    end
  end
end

config = {
  hello_world: ->() { puts 'Hello World' },
  hello_stars: "won’t work"
}

generate_methods(config)

hello_world
# => Hello World

hello_stars
# => undefined method 'call' for an instance of String (NoMethodError)


# ----


def generate_methods(config)
  config.each do |name, body|
    unless name.is_a?(Symbol)
      raise ArgumentError, "name must be a Symbol. Got #{name.class}"
    end

    unless body.is_a?(Proc)
      raise ArgumentError, "method body must be a Proc. Got #{body.class}"
    end

    define_method(name) do |*args, &blk|
      body.call(*args, &blk)
    end
  end
end

config = {
  hello_world: -> { puts 'Hello World' },
  hello_stars: "not_valid"
}

generate_methods(config)
# => method body must be a Proc. Got String (ArgumentError)
