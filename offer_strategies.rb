# Strategy pattern for different offer types
class OfferStrategy
  def calculate_discount(items, product_catalog)
    raise NotImplementedError, "Subclasses must implement calculate_discount"
  end
end

class RedWidgetHalfPriceOffer < OfferStrategy
  def calculate_discount(items, product_catalog)
    red_widget_count = items.count('R01')
    return 0 if red_widget_count < 2
    
    pairs = red_widget_count / 2
    red_widget_price = product_catalog['R01']
    (pairs * (red_widget_price * 0.5)).round(2)
  end
end

class NoOffer < OfferStrategy
  def calculate_discount(items, product_catalog)
    0
  end
end
