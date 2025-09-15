import 'package:flutter/material.dart';

class Favorite extends StatefulWidget {
  final List<Map<String, String>> favoriteProducts;

  const Favorite({Key? key, required this.favoriteProducts}) : super(key: key);

  @override
  State<Favorite> createState() => _FavoriteState();
}

class _FavoriteState extends State<Favorite> {
  late List<Map<String, String>> _favorites;

  @override
  void initState() {
    super.initState();
    _favorites = List.from(widget.favoriteProducts);
  }

  void _removeFromFavorites(String title) {
    setState(() {
      _favorites.removeWhere((product) => product['title'] == title);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Favorite',style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),),
      ),
      body: _favorites.isEmpty
          ? Center(child: Text('Chưa có sản phẩm yêu thích'))
          : ListView.builder(
        itemCount: _favorites.length,
        itemBuilder: (context, index) {
          final product = _favorites[index];
          return Card(
            margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: Image.asset(
                product['image']!,
                width: 50,
                height: 50,
                fit: BoxFit.cover,
              ),
              title: Text(product['title']!),
              subtitle: Text(product['price']!),
              trailing: IconButton(
                icon: Icon(Icons.favorite, color: Colors.red),
                onPressed: () => _removeFromFavorites(product['title']!),
              ),
            ),
          );
        },
      ),
    );
  }
}
