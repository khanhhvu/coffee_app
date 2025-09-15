import 'package:flutter/cupertino.dart';

import 'coffee_model.dart';

class FavoriteProvider with ChangeNotifier{
  final List<CoffeeModel> _favorites = [];
  List<CoffeeModel> get favorites => _favorites;
  void toggleFavorite(CoffeeModel coffee) {
    if (!_favorites.contains(coffee)) {
      _favorites.add(coffee);
    }else{
      _favorites.remove(coffee);
    }
    notifyListeners();
    }
    bool isFavorite(CoffeeModel coffee) {
    return _favorites.contains(coffee);
    }
}