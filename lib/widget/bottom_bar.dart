import 'package:coffee_app/widget/favorite.dart';
import 'package:coffee_app/widget/home_page.dart';
import 'package:coffee_app/widget/setting.dart';
import 'package:coffee_app/widget/shoping_bag.dart';
import 'package:flutter/material.dart';

class BottomBar extends StatefulWidget {
  const BottomBar({super.key});

  @override
  State<BottomBar> createState() => _BottomBarState();
}

class _BottomBarState extends State<BottomBar> {
  int _selectedIndex = 0;

  // Nếu sau này bạn có state chung (Provider, GetX, v.v) thì không cần truyền [] ở đây.
  static const List<Widget> _widgetOptions = <Widget>[
    HomePage(),
    Favorite(favoriteProducts: []),
    ShopingBag(cartProducts: []),
    Setting(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _widgetOptions[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_rounded, color: Color(0xffA97C37)),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite, color: Color(0xffA97C37)),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag, color: Color(0xffA97C37)),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person, color: Color(0xffA97C37)),
            label: '',
          ),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        selectedFontSize: 0,
        unselectedFontSize: 0,
        elevation: 8,
      ),
    );
  }
}
