require_relative 'basket'
require_relative 'offer_strategies'

product_catalog = {
  'R01' => 32.95,
  'G01' => 24.95,
  'B01' => 7.95
}

delivery_rules = {
  under_50: 4.95,
  under_90: 2.95,
  free: 0.0
}

offer_strategy = RedWidgetHalfPriceOffer.new

puts "=== Acme Widget Co - Shopping Basket Demo ==="
puts

puts "Example 1: Basic shopping (Blue + Green widgets)"
basic_basket = Basket.new(product_catalog, delivery_rules, NoOffer.new)
basic_basket.add('B01')
basic_basket.add('G01')
puts "Items: Blue Widget, Green Widget"
puts "Total: $#{basic_basket.total}"
puts

puts "Example 2: Shopping with red widget offer (2 Red widgets)"
offer_basket = Basket.new(product_catalog, delivery_rules, offer_strategy)
offer_basket.add('R01')
offer_basket.add('R01')
puts "Items: Red Widget, Red Widget (with 50% off second one)"
puts "Total: $#{offer_basket.total}"
puts

puts "Example 3: Mixed items (Red + Green widgets)"
mixed_basket = Basket.new(product_catalog, delivery_rules, NoOffer.new)
mixed_basket.add('R01')
mixed_basket.add('G01')
puts "Items: Red Widget, Green Widget"
puts "Total: $#{mixed_basket.total}"
puts

puts "Example 4: Large order (free delivery)"
large_basket = Basket.new(product_catalog, delivery_rules, offer_strategy)
large_basket.add('B01')
large_basket.add('B01')
large_basket.add('R01')
large_basket.add('R01')
large_basket.add('R01')
puts "Items: 2x Blue Widget, 3x Red Widget (with offers)"
puts "Total: $#{large_basket.total}"
puts

puts "=== Demo Complete ==="
puts "Run 'ruby test_basket.rb' to see unit tests"
