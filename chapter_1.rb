class InvoicesController
  def index
    if current_user.admin?
      @invoices = Invoice.all
    else
      @invoices = current_user.invoices
    end
  end
end

#-----
class InvoicesController
  def index
    if current_user.admin?
      @invoices = Invoice.all
    elsif current_user.accountant?
      @invoices = Invoice.where(accountant_id: current_user.id)
    else
      @invoices = current_user.invoices
    end
  end
end

#-----
class InvoicesController
  def index
    if current_user.admin?
      @invoices = Invoice.all
    elsif current_user.accountant?
      @invoices = Invoice.where(accountant_id: current_user.id)
    elsif current_user.intern?
      assigned_invoices = current_user.assigned_invoices.pluck(&:id)
      @invoices = Invoice.where(id: assigned_invoices)
    else
      @invoices = current_user.invoices
    end
  end
end

#-----
class InvoicesController
  def index
    @editable_invoices = []

    if current_user.admin?
      @invoices = Invoice.all
      @editable_invoices = @invoices
    elsif current_user.accountant?
      @invoices = Invoice.where(accountant_id: current_user.id)
      @editable_invoices = @invoices
    elsif current_user.intern?
      assigned_invoices = current_user.assigned_invoices.pluck(&:id)
      @invoices = Invoice.where(id: assigned_invoices)
      @editable_invoices = current_user.invoices
    else
      @invoices = current_user.invoices
      @editable_invoices = current_user.invoices
    end
  end
end

#-----
first_name, last_name = "Yukihiro Matsumoto  ".strip.downcase.split(" ")

puts first_name
# => "yukihiro"

puts last_name
# => "matsumoto"

#-----
class ApplicationController
  before_action :set_locale,
                 :authenticate_user!

  def set_locale
    I18n.locale = params[:locale]
  end
end

#-----
class ApplicationController
  before_action(:set_locale, :authenticate_user!)

  def set_locale
    I18n.locale = params[:locale]
  end
end

#-----
class ApplicationController
  before_action :set_locale,
                 :authenticate_user!

  def set_locale
    I18n.locale = params[:locale]
  end
end

#-----
"  Yukihiro Matsumoto  "
  .rstrip
  .lstrip
  .prepend("Creator Of Ruby! ")
  .scrub
  .downcase

# => "creator of ruby! yukihiro matsumoto"

#-----
even_numbers = []
numbers = [3, 12, 40, 32, 11]

numbers.each do |number|
  if number % 2 == 0
    even_numbers << number
  end
end

puts even_numbers

#-----
numbers = [3, 12, 40, 32, 11]
even_numbers = numbers.select { |n| n % 2 == 0 }

puts even_numbers

#-----
puts [3, 12, 40, 32, 11].select { |n| n % 2 == 0 }

#-----
numbers = [3, 12, 40, 32, 11]

puts numbers.select(&:even?)

#-----
names = ["Blake", "Tony", "Stacy"]

puts names.size
# => 3

puts names.count
# => 3

#-----
def valid(count)
  count < 10
end

puts valid(5)
# => true

#-----
def valid?(count)
  count < 10
end

puts valid?(5)
# => true

#-----
console.log(10 == "10") # returns true even though types mismatch
console.log(0 == false) # returns true because 0 is coerced to false

#-----
console.log(`0 is coerced ${0 == true}`) # returns 0 is coerced false
console.log(`1 is coerced ${1 == true}`) # returns 1 is coerced true
console.log(`2 is coerced ${2 == true}`) # returns 2 is coerced false

#-----
console.log(`[] == ![] is ${[] == ![]}`) # returns [] == ![] is true

#-----
def valid?(count)
  count < 10
end

puts valid?(5)
# => true

#-----
def valid?(count)
  if count < 10
    "yes"
  else
    "no"
  end
end

puts valid?(5)
# => "yes"

#-----
message = ''

if cats.count > 20
  message = "That’s too many"
else
  message = "Room for more"
end

#-----
message = cats.count > 20 ? "That’s too many" : "Room for more"

#-----
def method1(t, b)
  c = t + b
  return c
end

#-----
def sum(a, b)
  a + b
end

#-----
def log(message, level)
  if level.to_s == 'warning'
    puts "WARN: #{message}"
  elsif level.to_s == 'error'
    puts "ERROR: #{message}"
  end
end

log("An error occurred", :error)

#-----
def log(message, level)
  if level.to_s == 'warning'
    puts "WARN: #{message}"
  elsif level.to_s == 'info'
    puts "INFO: #{message}"
  elsif level.to_s == 'error'
    puts "ERROR: #{message}"
  end
end

log("Something happened", :info)

#-----
def log(message, level)
  puts "#{level.to_s.upcase}: #{message}"
end

log("An error occurred", :error)

#-----
def log_to_console(args)
  if args.length > 1
    if args[1] == 'warn'
      puts 'WARN: ' + args[0]
    elsif args[1] == 'error'
      puts 'ERROR: ' + args[0]
    else
      puts args[0]
    end
  end
end

args = ['A message', 'warn']
log_to_console(args)

#-----
def log_to_console(message, level = :info)
  if level == :warn
    puts 'WARN: ' + message
  elsif level == :error
    puts 'ERROR: ' + message
  else
    puts message
  end
end

log_to_console('A message', :warn)

#-----
def log_to_console(message, level)
  puts "#{level}: " + message
end

log_to_console('A message', :warn)

#-----
def log_to_console(message, level = :info)
  puts "#{level.to_s.upcase}: #{message}"
end

log_to_console('A message', :warn)
log_to_console('Another message', :anything_we_want)
log_to_console('Another message')
