class CoffeeListModel {
  static List<String> itemName = [
    'Chai Latte',
    'Matcha Latte',
    'Cappuccino',
    'Matcha',
    'Latte',
    'Chocolate',
    'Red Eye Coffee',
    'Iced Coffee',
  ];
  static List<String> itemPrice = [
    '\$4.99',
    '\$6.00',
    '\$7.00',
    '\$45.99',
    '\$9.99',
    '\$8.99',
    '\$10.00',
    '\$85.00',
  ];
  static List<String> itemImage = [
    ("assets/images/coffee1.png"),
    ("assets/images/coffee2.png"),
    ("assets/images/coffee2.png"),
    ("assets/images/coffee3.png"),
    ("assets/images/coffee3.png"),
    ("assets/images/coffee3.png"),
    ("assets/images/coffee3.png"),
    ("assets/images/coffee3.png"),
  ];

  CoffeeModel getById(int id) => CoffeeModel(
    id: id,
    name: itemName[id],
    price: itemPrice[id],
    image: itemImage[id],
  );

  CoffeeModel getByPosition(int position) {
    return getById(position);
  }
}

class CoffeeModel {
  final int id;
  final String name;
  final String image;
  final String price;

  const CoffeeModel({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
  });
  @override
  // TODO: implement hashCode
  int get hashCode => id;
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CoffeeModel && other.id == id;
  }
}
