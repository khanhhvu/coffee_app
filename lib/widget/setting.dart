import 'package:coffee_app/screens/login_model.dart';
import 'package:flutter/material.dart';

class Setting extends StatelessWidget {
  const Setting({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'SETTING',
          style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),
        ),
        automaticallyImplyLeading: false,
      ),
      body: ListView(
        children: [
          const SizedBox(height: 20),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('Thông tin tài khoản'),
            subtitle: const Text('Xem và chỉnh sửa thông tin cá nhân'),
            onTap: () {
              Navigator.pushNamed(context, '/account');
            },
          ),
          ListTile(
            leading: const Icon(Icons.shopping_bag),
            title: const Text('Đơn hàng đã đặt'),
            subtitle: const Text('Xem lịch sử mua hàng'),
            onTap: () {
              Navigator.pushNamed(context, '/orders');
            },
          ),
          ListTile(
            leading: const Icon(Icons.help_outline),
            title: const Text('Trung tâm trợ giúp'),
            subtitle: const Text('Câu hỏi thường gặp và liên hệ hỗ trợ'),
            onTap: () {
              Navigator.pushNamed(context, '/help_center');
            },
          ),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('Về chúng tôi'),
            subtitle: const Text('Thông tin về công ty'),
            onTap: () {
              Navigator.pushNamed(context, '/about_us');
            },
          ),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Đăng xuất'),
            onTap: () {
              Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context)=>LoginModel()),(Route<dynamic>route)=>false,);
            },
          ),
        ],
      ),
    );
  }
}
