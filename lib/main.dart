import 'package:flutter/material.dart';
import 'package:my_first_app/model/cart_provider.dart';
import 'package:my_first_app/model/wishlist_provider.dart';
import 'package:my_first_app/screens/bottom_navigbar.dart';
import 'package:my_first_app/screens/cartpage.dart';
import 'package:my_first_app/screens/checkoutpage.dart';
import 'package:my_first_app/screens/confirmpage.dart';
import 'package:my_first_app/screens/home.dart';
import 'package:my_first_app/screens/loginpage.dart';
import 'package:my_first_app/screens/profile.dart';
import 'package:my_first_app/screens/registerpage.dart';
import 'package:my_first_app/screens/splashscreen.dart';
import 'package:my_first_app/screens/wishlist.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => CartProvider(),

      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => FavouriteProvider()),
      ],

      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Homepage(),
      ),
    );
  }
}
//flutter build apk --release --split-per-abi