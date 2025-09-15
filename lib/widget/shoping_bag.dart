import 'package:flutter/material.dart';

class ShopingBag extends StatelessWidget {
  final List<Map<String, String>> cartProducts;

  const ShopingBag({Key? key, required this.cartProducts}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Shopping cart',style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),),
      ),
      body: cartProducts.isEmpty
          ? Center(child: Text('Giỏ hàng của bạn đang trống'))
          : ListView.builder(
        itemCount: cartProducts.length,
        itemBuilder: (context, index) {
          final product = cartProducts[index];
          return Card(
            margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: Image.asset(product['image'] ?? ''),
              title: Text(product['title'] ?? ''),
              subtitle: Text(product['price'] ?? ''),
              trailing: IconButton(
                icon: Icon(Icons.delete, color: Colors.red),
                onPressed: () {
                  // Chức năng xóa sẽ được thêm sau khi có logic đầy đủ
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
