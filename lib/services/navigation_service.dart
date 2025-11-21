import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class NavigationService extends ChangeNotifier {
  int _currentIndex = 0;

  int get currentIndex => _currentIndex;

  void setIndex(int index) {
    _currentIndex = index;
    notifyListeners();
  }

  static NavigationService of(BuildContext context) {
    return Provider.of<NavigationService>(context, listen: false);
  }
}
