import 'package:flutter/material.dart';
import 'package:my_first_app/model/provider_model.dart';

class FavouriteProvider extends ChangeNotifier {
  
  List<Cartmodel> favouriteList = [];

  // Check favourite
  bool isFavourite(Cartmodel product) {
    return favouriteList.contains(product);
  }

  // Add or remove favourite
  void toggleFavourite(Cartmodel product) {
    if (favouriteList.contains(product)) {
      favouriteList.remove(product);
    } else {
      favouriteList.add(product);
    }

    notifyListeners();
  }
}
