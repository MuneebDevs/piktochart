require_relative 'offer_strategies'
require_relative 'delivery_calculator'

class Basket
  def initialize(product_catalog, delivery_rules, offer_strategy = NoOffer.new, delivery_calculator = TieredDeliveryCalculator.new)
    @product_catalog = product_catalog
    @delivery_rules = delivery_rules
    @offer_strategy = offer_strategy
    @delivery_calculator = delivery_calculator
    @items = []
  end

  def add(product_code)
    unless @product_catalog.key?(product_code)
      raise ArgumentError, "Product code '#{product_code}' not found in catalog"
    end
    
    @items << product_code
  end

  def total
    subtotal = calculate_subtotal
    discount = calculate_discount
    delivery_cost = calculate_delivery_cost(subtotal - discount)
    
    (subtotal - discount + delivery_cost).round(2)
  end

  private

  def calculate_subtotal
    @items.sum { |product_code| @product_catalog[product_code] }
  end

  def calculate_delivery_cost(subtotal)
    @delivery_calculator.calculate(subtotal, @delivery_rules)
  end

  def calculate_discount
    @offer_strategy.calculate_discount(@items, @product_catalog)
  end
end
