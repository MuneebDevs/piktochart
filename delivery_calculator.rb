# Strategy pattern for delivery cost calculation
class DeliveryCalculator
  def calculate(subtotal, delivery_rules)
    raise NotImplementedError, "Subclasses must implement calculate"
  end
end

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
