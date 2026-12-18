void main() {
  Map<String, double> productPrices = {
    'Laptop': 1200.0,
    'Mouse': 45.0,
    'Keyboard': 150.0,
    'Headphones': 90.0,
    'Monitor': 350.0,
    'USB Hub': 30.0,
  };
  List<String> cart = ['Laptop', 'Mouse', 'Headphones'];
  if (cart.isEmpty) {
    print('Cart is empty.');
    return;
  }
  double totalPrice = 0.0;
  String mostExpensiveItem = '';
  double highestPrice = -1.0;

  print('--- Cart Items ---');
  for (String item in cart) {

    double? price = productPrices[item];
    if (price == null) {
      print('$item: Not found in catalog');
      continue;
    }
    print('$item: $price');
    totalPrice += price;

    if (price > highestPrice) {
      highestPrice = price;
      mostExpensiveItem = item;
    }
  }

  double finalPrice = calculateFinalPrice(totalPrice);
  double discountAmount = totalPrice - finalPrice;

  print('\n--- Summary ---');
  print('Total before discount: $totalPrice');
  if (discountAmount > 0) {
    print('Discount (10%): -$discountAmount');
  } else {
    print('Discount: None (total must exceed 1000)');
  }
  print('Final price: $finalPrice');
  if (mostExpensiveItem.isNotEmpty) {
    print('Most expensive item in cart: $mostExpensiveItem ($highestPrice)');
  }
}

double calculateFinalPrice(double total) {
  if (total > 1000) {
    return total * 0.9;
  }
  return total;
}