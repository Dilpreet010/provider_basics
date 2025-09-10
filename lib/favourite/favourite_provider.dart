import 'package:flutter/material.dart';

class FavouriteProvider with ChangeNotifier {
  List<int> _addItem = [];
  List<int> get addItem => _addItem;

  void selectItem(index) {
    _addItem.add(index);
    notifyListeners();
  }

  void deselectItem(index) {
    _addItem.remove(index);
    notifyListeners();
  }
}
