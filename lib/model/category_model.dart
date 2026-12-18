import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CategoryModel {
  String? name;
  Icon? iconssssss;
  CategoryModel({required this.iconssssss, required this.name});
}

List<CategoryModel> categorylist = [
  CategoryModel(iconssssss: Icon(Icons.watch), name: "Watch"),
  CategoryModel(iconssssss: Icon(Icons.shopping_bag), name: "Bags"),
  CategoryModel(iconssssss: Icon(Icons.watch), name: "glass"),
  CategoryModel(iconssssss: Icon(Icons.checkroom), name: "clothes"),
  CategoryModel(iconssssss: Icon(Icons.face_retouching_natural), name: "Beauty"),
  CategoryModel(iconssssss: Icon(Icons.smartphone), name: "Phones"),
  CategoryModel(iconssssss: Icon(Icons.menu_book), name: "Books"),
  CategoryModel(iconssssss: Icon(Icons.grid_view), name: "more"),
];
