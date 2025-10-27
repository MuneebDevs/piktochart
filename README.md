# Acme Widget Co - Shopping Basket System

A Ruby implementation of a shopping basket system for Acme Widget Co with configurable product catalog, delivery rules, and special offers using strategy patterns and dependency injection.

## Overview

This system provides a flexible shopping basket that calculates totals including delivery costs and applies special offers. The implementation uses strategy patterns for extensibility and dependency injection for testability.

## Features

- **Product Catalog**: Support for multiple products with configurable pricing
- **Dynamic Delivery Pricing**: Tiered delivery costs based on order total
- **Special Offers**: Strategy pattern-based discount system
- **Strategy Pattern**: Extensible architecture for offers and delivery calculation
- **Dependency Injection**: Highly testable and configurable design
- **Input Validation**: Proper error handling for invalid products
- **Unit Tests**: Comprehensive test coverage

## Product Catalog

| Product | Code | Price |
|---------|------|-------|
| Red Widget | R01 | $32.95 |
| Green Widget | G01 | $24.95 |
| Blue Widget | B01 | $7.95 |

## Delivery Rules

- Orders under $50: $4.95 delivery
- Orders under $90: $2.95 delivery  
- Orders $90 or more: Free delivery

## Special Offers

- **Red Widget Half Price**: Buy one red widget, get the second half price (applies to pairs)

## Usage

```ruby
require_relative 'basket'
require_relative 'offer_strategies'

# Configuration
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

# Using strategy pattern for offers
offer_strategy = RedWidgetHalfPriceOffer.new

# Create basket with dependency injection
basket = Basket.new(product_catalog, delivery_rules, offer_strategy)
basket.add('R01')
basket.add('G01')

# Get total
total = basket.total
```

## Running the Code

```bash
# Run demonstration
ruby main.rb

# Run unit tests
ruby test_basket.rb
```

## Architecture

### File Structure

```
acme-widget-co/
├── basket.rb              # Core business logic
├── offer_strategies.rb    # Strategy pattern for offers
├── delivery_calculator.rb # Strategy pattern for delivery
├── main.rb               # Demo script (usage examples)
├── test_basket.rb        # Unit tests (verification)
└── README.md             # Documentation
```

### Core Classes

#### Basket Class
The `Basket` class uses dependency injection and strategy patterns:
- `product_catalog`: Hash mapping product codes to prices
- `delivery_rules`: Hash with delivery cost thresholds
- `offer_strategy`: Strategy object for discount calculation
- `delivery_calculator`: Strategy object for delivery cost calculation

#### Strategy Pattern Implementation

**Offer Strategies** (`offer_strategies.rb`):
- `OfferStrategy`: Abstract base class
- `RedWidgetHalfPriceOffer`: Implements red widget discount logic
- `NoOffer`: No discount strategy

**Delivery Calculators** (`delivery_calculator.rb`):
- `DeliveryCalculator`: Abstract base class
- `TieredDeliveryCalculator`: Implements tiered delivery pricing

### Key Methods

- `add(product_code)`: Adds a product to the basket with validation
- `total`: Calculates the total cost including delivery and discounts

### Design Principles

1. **Strategy Pattern**: Extensible offer and delivery calculation systems
2. **Dependency Injection**: All dependencies injected at construction
3. **Separation of Concerns**: Each class has a single responsibility
4. **Input Validation**: Proper error handling for invalid inputs
5. **Testability**: Highly testable through dependency injection

## How It Works

### Total Calculation Flow

The basket calculates the final total through a systematic process:

1. **Subtotal Calculation**: Sums up all item prices from the product catalog
2. **Discount Application**: Applies available special offers to reduce the subtotal
3. **Delivery Cost Calculation**: Determines delivery cost based on the discounted amount
4. **Final Total**: Returns `(subtotal - discount + delivery_cost)` rounded to 2 decimal places

### Detailed Calculation Example

For a basket with `R01, R01` (two red widgets):

1. **Subtotal**: $32.95 + $32.95 = $65.90
2. **Discount**: Second red widget gets 50% off = $32.95 × 0.5 = $16.48
3. **After Discount**: $65.90 - $16.48 = $49.42
4. **Delivery**: Since $49.42 < $50, delivery = $4.95
5. **Final Total**: $49.42 + $4.95 = $54.37

### Strategy Pattern Implementation

The system uses strategy patterns for both offers and delivery calculation:

**Offer Strategy Example:**
```ruby
class RedWidgetHalfPriceOffer < OfferStrategy
  def calculate_discount(items, product_catalog)
    red_widget_count = items.count('R01')
    return 0 if red_widget_count < 2
    
    pairs = red_widget_count / 2
    red_widget_price = product_catalog['R01']
    (pairs * (red_widget_price * 0.5)).round(2)
  end
end
```

**Delivery Calculator Example:**
```ruby
class TieredDeliveryCalculator < DeliveryCalculator
  def calculate(subtotal, delivery_rules)
    if subtotal < 50
      delivery_rules[:under_50]
    elsif subtotal < 90
      delivery_rules[:under_90]
    else
      delivery_rules[:free]
    end
  end
end
```

**Examples:**
- 2 red widgets → 1 pair → 1 × 50% discount
- 3 red widgets → 1 pair → 1 × 50% discount (third widget pays full price)
- 4 red widgets → 2 pairs → 2 × 50% discount

## Assumptions Made

### 1. Product Pricing
- **Blue Widget (B01)**: Price of $7.95 was inferred from test case calculations
- **Product Codes**: Assumed to be case-sensitive strings ('R01', 'G01', 'B01')

### 2. Offer Application
- **Red Widget Offer**: Only applies to pairs of red widgets (R01)
- **Discount Timing**: Discounts are applied before delivery cost calculation
- **Multiple Pairs**: Each pair of red widgets gets the discount independently

### 3. Delivery Calculation
- **Threshold Logic**: Uses "less than" comparisons for delivery thresholds
- **Post-Discount**: Delivery cost is calculated on the amount after discounts are applied
- **Rounding**: Final total is rounded to 2 decimal places

### 4. Basket Behavior
- **Item Storage**: Items are stored as an array of product codes
- **No Quantity Tracking**: Each `add()` call adds one item (no quantity parameter)
- **No Item Removal**: No functionality to remove items once added
- **No Duplicate Handling**: Multiple identical items are stored as separate entries

### 5. Configuration
- **Flexible Design**: All pricing, rules, and offers are configurable at initialization
- **Hash Structure**: Uses symbol keys for delivery rules and offers
- **String Keys**: Product catalog uses string keys for product codes

### 6. Error Handling
- **Input Validation**: Validates product codes against catalog
- **Error Messages**: Provides meaningful error messages for invalid inputs
- **No Negative Values**: Assumes all prices and rules are positive
- **No Empty Basket**: No special handling for empty baskets

### 7. Future Extensibility
- **Offer System**: Designed to support multiple concurrent offers
- **Product Types**: Easy to add new products to the catalog
- **Rule Changes**: Delivery rules can be modified without code changes

## Testing

The system includes comprehensive unit tests covering:
- Basic basket functionality
- Red widget offer application
- Delivery cost tiers
- Input validation and error handling

Run tests with:
```bash
ruby test_basket.rb
```

## Future Enhancements

- Support for multiple concurrent offers
- Product quantity tracking
- Remove items functionality
- Clear basket functionality
- Additional offer types (percentage discounts, buy X get Y free, etc.)
- Database persistence
- API endpoints
- User interface
