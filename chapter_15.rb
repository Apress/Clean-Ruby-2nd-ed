colors = %w[red blue green orange yellow purple]
odd_colors = []

colors.each do |color|
  index = colors.index(color)
  odd_colors << color if index.odd?
end

puts odd_colors.inspect

# ----

colors = %w[red blue green orange yellow purple]
odd_colors = []

colors.each_with_index do |color, index|
  odd_colors << color if index.odd?
end

puts odd_colors.inspect

# ----

require 'benchmark'

n = 100
SIZE = 1000

COLORS = Array.new(SIZE) { |i| "color#{i}" }

def odd_colors_slow
  odd_colors = []

  COLORS.each do |color|
    index = COLORS.index(color)
    odd_colors << color if index.odd?
  end

  odd_colors
end

def odd_colors_fast
  odd_colors = []

  COLORS.each_with_index do |color, index|
    odd_colors << color if index.odd?
  end

  odd_colors
end

Benchmark.bm do |x|
  x.report('slow') { n.times { odd_colors_slow } }
  x.report('fast') { n.times { odd_colors_fast } }
end

# ----

RSpec.describe '#odd_colors', tags: :performance do
  let(:iterations) { 1_000 }

  it 'completes in under 1 second' do
    elapsed = Benchmark.realtime do
      iterations.times { odd_colors }
    end

    expect(elapsed).to be < 1.0
  end
end
