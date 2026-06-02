section .data
   msg     db      "Hello World!", 0x0A
   len     equ     $ - msg

section .text
   global _start

_start:
   mov     rax, 1
   mov     rdi, 1
   mov     rsi, msg
   mov     rdx, len
   syscall

   mov     rax, 60
   xor     rdi, rdi
   syscall

#-----
#include <iostream>
using namespace std;

int main() {
  cout << "Hello, World!";
  return 0;
}

#-----
class LineItem
  attr_accessor :total

  def initialize(total)
    @total = total
  end
end

class Invoice
  attr_accessor :total

  def initialize(line_items)
    @line_items = line_items
  end

  def calculate_total!
    @total = @line_items.sum { |item| item.total }
  end

  def pay(amount)
    @total -= amount
  end

  def refund(amount)
    @total += amount
  end

  def send_reminder(email)
    Mail.to(email, "Pay invoice!")
  end
end

invoice = Invoice.new([
  LineItem.new(10),
  LineItem.new(20)
])

invoice.calculate_total!
invoice.send_reminder("unpaid@apress.com")
invoice.pay(30)
invoice.refund(5)

#-----
class Invoice
  def initialize(line_items)
    @line_items = line_items
  end

  def calculate_total!
    @total = @line_items.sum { |item| item.total }
  end
end

class Payment
  def initialize(invoice)
    @invoice = invoice
  end

  def pay(amount)
    @invoice.total -= amount
  end

  def refund(amount)
    @invoice.total += amount
  end
end

class PaymentMailer
  def initialize(user, invoice)
    @user = user
    @invoice = invoice
  end

  def reminder
    Mail.to(@user, "Pay your bill!")
  end
end

#-----
class JSONParser
  def initialize(raw_data)
    @raw_data = raw_data
  end

  def to_models
    # parse JSON into model objects
  end
end

class XMLParser
  def initialize(raw_data)
    @raw_data = raw_data
  end

  def to_models
    # parse XML into model objects
  end
end

class DataSerializer
  def initialize(format)
    @format = format
  end

  def deserialize(raw_data)
    parser = case @format
             when "JSON"
               JSONParser.new(raw_data)
             when "XML"
               XMLParser.new(raw_data)
             end

    parser.to_models
  end
end

#-----
class DataSerializer
  def initialize(format)
    @format = format
  end

  def deserialize(raw_data)
    parser.new(raw_data).to_models
  end

  private

  def parser
    "#{@format.upcase}Parser".safe_constantize
  end
end

#-----
class Vehicle
  attr_accessor :make, :model

  def start
  end

  def drive
  end

  def fill_gas_tank
  end
end

class GasolinePoweredCar < Vehicle
end

class ElectricCar < Vehicle
  def fill_gas_tank
    raise NotImplementedError, "Don’t put gas in this car!"
  end

  def charge
  end
end

#-----
def run_diagnostics(vehicle)
  vehicle.start
  vehicle.drive
  vehicle.fill_gas_tank # Won’t work on EV cars
end

generic_vehicle = Vehicle.new
run_diagnostics(generic_vehicle)

gas_vehicle = GasolinePoweredCar.new
run_diagnostics(gas_vehicle)

electric_vehicle = ElectricCar.new
run_diagnostics(electric_vehicle) # <- Doesn’t work!

#-----
class Vehicle
  attr_accessor :make, :model

  def start
  end

  def drive
  end

  def refuel
    raise NotImplementedError, "not implemented yet"
  end
end

#-----
def run_diagnostics(vehicle)
  vehicle.start
  vehicle.drive
  vehicle.refuel # OK with EV cars
end

generic_vehicle = Vehicle.new
run_diagnostics(generic_vehicle)

gas_vehicle = GasolinePoweredCar.new
run_diagnostics(gas_vehicle)

electric_vehicle = ElectricCar.new
run_diagnostics(electric_vehicle) # <- Now it works!

#-----
public interface ISavable {
  void save();
}

public class File : ISavable {
  public void save() {
    // Save it!
  }
}

ISavable file = new File();
file.save();

#-----
class File
  def self.create(file_name, content, encrypt)
    if encrypt
      # encrypt the content
    end

    # create file with content
  end
end

# inside of a user dashboard
File.save("report.csv", "1234", false)

# inside an admin dashboard
File.save("secret.txt", "password", true)

#-----
class File
  def self.create(file_name, content)
    # create file with content
  end
end

# inside of a user dashboard
content = "1234"
File.save("report.csv", content)

# inside an admin dashboard
content = encrypt("password")
File.save("secret.txt", content)

#-----
class UserSetup
  def initialize(user)
    @user = user
    @mailer = UserMailer.new
  end

  def perform
    # ... setup logic ...
    @mailer.welcome(user).deliver_now
  end
end

#-----
class UserSetup
  def initialize(user, mailer)
    @user = user
    @mailer = mailer
  end

  def perform
    # ... setup logic ...
    @mailer.welcome(user).deliver_now
  end
end

#-----
class UserSetup
  def initialize(user, mailer: UserMailer.new)
    @user = user
    @mailer = mailer
  end

  def perform
    # ... setup logic ...
    @mailer.welcome(user).deliver_now
  end
end

#-----
class Color
  def initialize(red, green, blue)
    @rgb = [red, green, blue]
  end

  # Convert to hex for the web
  def hex
    unless @rgb.all? { |v| v.between?(0, 255) }
      raise ArgumentError, "Invalid Values"
    end

    hex_color = @rgb.map do |color|
      color.to_s(16).rjust(2, '0').upcase
    end.join

    "##{hex_color}"
  end

  # Convert to CMYK for the printers
  def cmyk
    r, g, b = @rgb.map { |color| color / 255.0 }
    k = 1 - [r, g, b].max

    return [0, 0, 0, 1] if k == 1

    [
      ((1 - r - k) / (1 - k) * 100).round(2),
      ((1 - g - k) / (1 - k) * 100).round(2),
      ((1 - b - k) / (1 - k) * 100).round(2),
      (k * 100).round(2)
    ]
  end
end

#-----
class Rating
  def initialize(stars)
    @stars = stars.clamp(0, 5)
  end

  def percentage
    ((@stars.to_f / 5.0) * 100).to_i
  end
end

#-----
class Rating
  def initialize(stars)
    @stars = stars.clamp(0, 5)
  end

  def percentage
    (@stars * 20).round
  end
end

#-----
class TaxCalculator
  TAX_RATE = 0.05

  def total_with_tax(total)
    total *= TAX_RATE
  end
end

class ShoppingCart
  TAX_RATE = 0.05

  def initialize(items)
    @items = items
  end

  def total
    sum = @items.sum { |item| item.price }
    sum *= TAX_RATE
  end
end

#-----
class ShoppingCart
  TAX_RATE = 0.05

  def initialize(items)
    @items = items
  end

  def total
    sum = @items.sum { |item| item.price }
    TaxCalculator.total_with_tax(sum)
  end
end
