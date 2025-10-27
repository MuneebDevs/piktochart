#!/usr/bin/env ruby
# Simple unit tests to demonstrate testing approach
require_relative 'basket'
require_relative 'offer_strategies'
require_relative 'delivery_calculator'

class TestRunner
  def self.run_tests
    puts "=== Running Basket Unit Tests ==="
    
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
    
    test_basic_basket(product_catalog, delivery_rules)
    test_red_widget_offer(product_catalog, delivery_rules)
    test_mixed_items(product_catalog, delivery_rules)
    test_large_order_with_offers(product_catalog, delivery_rules)
    test_input_validation(product_catalog, delivery_rules)
    
    puts "\n=== All Tests Completed ==="
  end
  
  private
  
  def self.test_basic_basket(catalog, delivery_rules)
    puts "\n--- Test: Basic Basket Functionality ---"
    basket = Basket.new(catalog, delivery_rules)
    basket.add('B01')
    basket.add('G01')
    
    expected = 37.85
    actual = basket.total
    
    assert_equal(expected, actual, "Basic basket total")
  end
  
  def self.test_red_widget_offer(catalog, delivery_rules)
    puts "\n--- Test: Red Widget Offer ---"
    basket = Basket.new(catalog, delivery_rules, RedWidgetHalfPriceOffer.new)
    basket.add('R01')
    basket.add('R01')
    
    expected = 54.37
    actual = basket.total
    
    assert_equal(expected, actual, "Red widget offer")
  end
  
  def self.test_mixed_items(catalog, delivery_rules)
    puts "\n--- Test: Mixed Items (R01, G01) ---"
    basket = Basket.new(catalog, delivery_rules, NoOffer.new)
    basket.add('R01')
    basket.add('G01')
    
    expected = 60.85
    actual = basket.total
    
    assert_equal(expected, actual, "Mixed items total")
  end
  
  def self.test_large_order_with_offers(catalog, delivery_rules)
    puts "\n--- Test: Large Order with Offers (B01, B01, R01, R01, R01) ---"
    basket = Basket.new(catalog, delivery_rules, RedWidgetHalfPriceOffer.new)
    basket.add('B01')
    basket.add('B01')
    basket.add('R01')
    basket.add('R01')
    basket.add('R01')
    
    expected = 98.27
    actual = basket.total
    
    assert_equal(expected, actual, "Large order with offers")
  end
  
  def self.test_input_validation(catalog, delivery_rules)
    puts "\n--- Test: Input Validation ---"
    basket = Basket.new(catalog, delivery_rules)
    
    begin
      basket.add('INVALID')
      puts "❌ FAIL: Should have raised error for invalid product"
    rescue ArgumentError => e
      puts "✅ PASS: Correctly raised error: #{e.message}"
    end
  end
  
  def self.assert_equal(expected, actual, test_name)
    if (expected - actual).abs < 0.01
      puts "✅ PASS: #{test_name} - Expected: #{expected}, Got: #{actual}"
    else
      puts "❌ FAIL: #{test_name} - Expected: #{expected}, Got: #{actual}"
    end
  end
end

if __FILE__ == $0
  TestRunner.run_tests
end
