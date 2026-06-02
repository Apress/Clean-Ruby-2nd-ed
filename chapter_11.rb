class CalculatorTest
  private

  # Test if two values are equal
  def equal?(a, b)
    if a == b
      puts "PASS"
    else
      puts "FAIL"
    end
  end
end

# ----

class CalculatorTest
  def should_add_two_values
    expected = 5

    calc = Calculator.new

    result = calc.add(3, 2)

    equal?(result, expected)
  end

  private

  # Test if two values are equal
  def equal?(a, b)
    if a == b
      puts "PASS"
    else
      puts "FAIL"
    end
  end
end

tests = CalculatorTest.new
tests.should_add_two_values

# ----

class Calculator
  def add(a, b)
    a + b
  end
end

# ----

class CalculatorTest
  def should_add_two_nil_values
    expected = 0

    calc = Calculator.new
    result = calc.add(nil, nil)

    equal?(result, expected)
  end
end

tests.should_add_two_nil_values

# ----

class Calculator
  def add(a, b)
    a.to_i + b.to_i
  end
end

# ----

class Calculator
  def add(a, b)
    a.to_i + b.to_i
  end

  def subtract(a, b)
    a.to_i - b.to_i
  end
end

# ----

RSpec.describe Calculator do
  it "returns added value" do
    c = Calculator.new
    expect(c.add(2, 2)).to eq(4)
  end

  it "returns subtracted value" do
    c = Calculator.new
    expect(c.subtract(4, 2)).to eq(2)
  end
end

# ----

RSpec.describe Calculator do
  context "#add" do
    it "returns sum of two values" do
      expected = 4
      actual = subject.add(2, 2)
      expect(actual).to eq(expected)
    end

    it "adds negative values" do
      expected = 1
      actual = subject.add(-2, 3)
      expect(actual).to eq(expected)
    end
  end

  context "#subtract" do
    it "returns difference of two values" do
      expected = 1
      actual = subject.subtract(3, 2)
      expect(actual).to eq(expected)
    end

    it "subtracts negative values" do
      expected = -5
      actual = subject.subtract(-2, 3)
      expect(actual).to eq(expected)
    end
  end
end
