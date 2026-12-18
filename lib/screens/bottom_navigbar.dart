import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:my_first_app/screens/cartpage.dart';
import 'package:my_first_app/screens/cartttt.dart';
import 'package:my_first_app/screens/home.dart';
import 'package:my_first_app/screens/profile.dart';
import 'package:my_first_app/screens/wishlist.dart';

class Navig extends StatefulWidget {
  const Navig({super.key});

  @override
  State<Navig> createState() => _NavigState();
}

class _NavigState extends State<Navig> {
  int selectedindex = 0;

  final List page = [Homepage(), FavouriteScreen(), cartpageeeee(), Profile()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: page[selectedindex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedindex,
        onDestinationSelected: (index) {
          setState(() {
            selectedindex = index;
          });
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: "Home"),
          NavigationDestination(
            icon: Icon(Icons.favorite_border),
            label: "Wishlist",
          ),

          NavigationDestination(icon: Icon(Icons.shopping_cart), label: "Cart"),

          NavigationDestination(
            icon: Icon(Icons.person_2_outlined),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
