import 'package:coffee_app/widget/favorite.dart';
import 'package:coffee_app/widget/setting.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedCategoryIndex = 0;
  int selectedBottomIndex = 0;

  final List<String> categories = ["Coffee", "Beer", "Wine Bar", "Juice"];
  final List<Map<String, String>> favoriteProducts = [];
  final Set<String> favoritenames = {};

  void toggleFavorite(String image, String name, String price) {
    setState(() {
      if (favoritenames.contains(name)) {
        favoritenames.remove(name);
        favoriteProducts.removeWhere((product) => product['name'] == name);
      } else {
        favoritenames.add(name);
        favoriteProducts.add({'image': image, 'name': name, 'price': price});
      }
    });
  }

  void goToSettings() {
    Navigator.push(context, MaterialPageRoute(builder: (context) => Setting()));
  }

  void goToFavorites() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Favorite(favoriteProducts: favoriteProducts),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundImage: AssetImage('assets/images/avatar.png'),
            // your avatar
            backgroundColor: Colors.orange.shade100,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.menu, color: Colors.black87),
            onPressed: () {},
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RichText(
              text: TextSpan(
                text: 'Hi, ',
                style: TextStyle(fontSize: 28, color: Colors.black),
                children: [
                  TextSpan(
                    text: 'Khanh',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Coffee shop, beer & wine...',
                      prefixIcon: Icon(Icons.search),
                      filled: true,
                      fillColor: Colors.grey.shade200,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30.0),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            SizedBox(
              height: 40,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final isSelected = index == selectedCategoryIndex;
                  return GestureDetector(
                    onTap: () => setState(() => selectedCategoryIndex = index),
                    child: Container(
                      margin: EdgeInsets.only(right: 12),
                      padding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.brown : Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Center(
                        child: Text(
                          categories[index],
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: isSelected ? Colors.white : Colors.black,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 20),
            SizedBox(
              height: 250,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _buildProductCard(
                    image: 'assets/images/coffee1.png',
                    name: 'Chai Latte',
                    price: '\$85.00',
                  ),
                  _buildProductCard(
                    image: 'assets/images/coffee2.png',
                    name: 'Matcha Latte',
                    price: '\$22.00',
                  ),
                  _buildProductCard(
                    image: 'assets/images/coffee3.png',
                    name: 'Red Eye Coffee',
                    price: '\$60.00',
                  ),
                  _buildProductCard(
                    image: 'assets/images/coffee3.png',
                    name: 'Iced Coffee',
                    price: '\$22.00',
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Text(
                  "Frozen Beverages",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
                Spacer(),
                Text(
                  "See all",
                  style: TextStyle(fontSize: 14, color: Color(0xffA97C37)),
                ),
              ],
            ),
            SizedBox(height: 20),
            SizedBox(
              height: 250,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _buildProductCard(
                    image: 'assets/images/coffee2.png',
                    name: 'Cappuccino',
                    price: '\$22.00',
                  ),
                  _buildProductCard(
                    image: 'assets/images/coffee2.png',
                    name: 'Matcha ',
                    price: '\$22.00',
                  ),
                  _buildProductCard(
                    image: 'assets/images/coffee2.png',
                    name: ' Latte',
                    price: '\$22.00',
                  ),
                  _buildProductCard(
                    image: 'assets/images/coffee2.png',
                    name: ' Chocolate',
                    price: '\$22.00',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductCard({
    required String image,
    required String name,
    required String price,
    bool isHighlighted = false,
  }) {
    return Container(
      width: 160,
      margin: EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        color: isHighlighted ? Colors.brown.shade100 : Colors.grey.shade100,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(image, height: 80),
          SizedBox(height: 10),
          Text(name, style: TextStyle(fontWeight: FontWeight.w600)),
          Text(price, style: TextStyle(color: Colors.grey)),
          IconButton(
            icon: Icon(
              favoritenames.contains(name)
                  ? Icons.favorite
                  : Icons.favorite_border,
              color: favoritenames.contains(name) ? Colors.red : Colors.brown,
            ),
            onPressed: () => toggleFavorite(image, name, price),
          ),
          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('$name đã được thêm vào giỏ hàng')),
              );
            },
            style: ElevatedButton.styleFrom(
              shape: CircleBorder(),
              padding: EdgeInsets.all(16),
              backgroundColor: Color(0xffA97C37),
            ),
            child: Icon(Icons.shopping_cart, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
