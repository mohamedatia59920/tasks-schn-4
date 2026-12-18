void main() {
  Map<String, double> products = {
    'Laptop': 1200.0,
    'Mouse': 25.0,
    'Keyboard': 150.0,
    'Headphones': 85.0,
    'Monitor': 320.0,
  };
  String mostExpensiveName = products.keys.first;
  double mostExpensivePrice = products.values.first;

  String cheapestName = products.keys.first;
  double cheapestPrice = products.values.first;

  double totalPrice = 0.0;
  List<String> above100 = [];
  print('--- All Products & Prices ---');

  for (var entry in products.entries) {
    String name = entry.key;
    double price = entry.value;

    // طباعة كل منتج وسعره
    print('$name: $price');

    // تحديث أغلى منتج
    if (price > mostExpensivePrice) {
      mostExpensivePrice = price;
      mostExpensiveName = name;
    }

    // تحديث أرخص منتج
    if (price < cheapestPrice) {
      cheapestPrice = price;
      cheapestName = name;
    }

    // جمع الإجمالي
    totalPrice += price;

    // تسجيل المنتجات التي سعرها أكبر من 100
    if (price > 100) {
      above100.add('$name ($price)');
    }
  }

  // 3. طباعة الملخص النهائي
  print('\n--- Summary ---');
  print('Most expensive: $mostExpensiveName ($mostExpensivePrice)');
  print('Cheapest: $cheapestName ($cheapestPrice)');
  print('Total price: $totalPrice');
  print('Products > 100: ${above100.isEmpty ? "None" : above100.join(", ")}');
}