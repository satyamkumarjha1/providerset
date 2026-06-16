import 'package:flutter/material.dart';

class MovieProvider with ChangeNotifier {
  List favoriteList = [];

  addtoList(index) {
    favoriteList.add(index);
    notifyListeners();
  }

  removetoList(index) {
    favoriteList.remove(index);
    notifyListeners();
  }
}
