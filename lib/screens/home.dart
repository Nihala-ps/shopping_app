import 'package:flutter/material.dart';
import 'package:my_first_app/model/cart_provider.dart';
import 'package:my_first_app/model/category_model.dart';
import 'package:my_first_app/model/product_details.dart';
import 'package:my_first_app/model/wishlist_provider.dart';

import 'package:my_first_app/screens/cartttt.dart';
import 'package:my_first_app/screens/profile.dart';
import 'package:my_first_app/screens/wishlist.dart';
import 'package:provider/provider.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final nameController = TextEditingController();

  int selectedIndex = 0;
  int selectedindex = 0;

  @override
  Widget build(BuildContext context) {
    List<Widget> pages = [
      Homepage(),
      FavouriteScreen(),
      cartpageeeee(),
      Profile(),
    ];
    // providr access
    bool isFavorite = false;
    final product = Provider.of<CartProvider>(context);
    final Wishlistt = Provider.of<FavouriteProvider>(context);
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          leading: Icon(Icons.arrow_back),
          backgroundColor: const Color.fromARGB(255, 20, 62, 83),
          title: Text(
            "Ecommerce App",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: const Color.fromARGB(255, 241, 237, 237),
              fontSize: 25,
            ),
          ),
          // actions: [
          //   Padding(
          //     padding: EdgeInsets.all(8.0),
          //     child: Row(
          //       children: [
          //         Icon(
          //           Icons.favorite_border,
          //           color: const Color.fromARGB(255, 244, 242, 242),
          //         ),
          //         Icon(
          //           Icons.shopping_cart,
          //           color: const Color.fromARGB(255, 255, 249, 249),
          //         ),
          //       ],
          //     ),
          //   ),
          // ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 22),
                        child: Container(
                          height: 160,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(255, 20, 62, 83),
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                      ),

                      Positioned(
                        top: -19,
                        right: 20,
                        height: 200,
                        width: 200,
                        child: Image.asset('assets/add.png', fit: BoxFit.fill),
                      ),
                      Positioned(
                        top: 30,
                        left: 15,
                        child: Text(
                          'Best Seller !',
                          style: TextStyle(color: Colors.white, fontSize: 15),
                        ),
                      ),
                      Positioned(
                        top: 50,
                        bottom: 50,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            ' Shopping Journey !',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 25,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 22,
                        left: 20,
                        child: TextButton(
                          onPressed: () {
                            print("Shop Now clicked");
                          },
                          style: TextButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: const Color.fromARGB(
                              255,
                              20,
                              62,
                              83,
                            ),
                          ),
                          child: Text("Shop Now"),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 10),

                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      Icon(
                        Icons.category_outlined,
                        color: Color.fromARGB(255, 20, 62, 83),
                      ),
                      SizedBox(width: 20),
                      Text(
                        'Categories',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 80,
                  child: ListView.builder(
                    shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    itemCount: categorylist.length,
                    itemBuilder: (context, index) {
                      var catlist = categorylist[index];
                      return Column(
                        children: [
                          CircleAvatar(
                            child: Icon(
                              color: const Color.fromARGB(255, 20, 13, 13),
                              catlist.iconssssss!.icon,
                              size: 30,
                            ),
                          ),
                          SizedBox(width: 70),
                          Text(catlist.name.toString()),
                        ],
                      );
                    },
                    // itemBuilder: (context, rowIndex) {
                    //   return Expanded(
                    //         child: Column(
                    //           children: [
                    //             Icon(prod.iconssssss!.icon, size: 30),
                    //             SizedBox(height: 8),
                    //             Text(prod.name.toString()),
                    //           ],
                    //         ),
                    //       );
                    //     }
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Icon(
                      //   Icons.thumb_up_alt_outlined,
                      //   color: Color.fromARGB(255, 20, 62, 83),
                      // ),SizedBox(width: 5,),
                      Text(
                        'Recommended',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      SizedBox(width: 160),
                      Text(
                        'See more',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: const Color.fromARGB(255, 20, 62, 83),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 5),
                GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: product.products.length,

                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.85,
                  ),

                  itemBuilder: (context, index) {
                    var cartprod = product.products[index];

                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Stack(
                        children: [
                          Positioned.fill(child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        Productviewpage(viewprod: cartprod),
                                  ),
                                );
                              },
                              child: Container(
                                width: double.infinity,
                                //  height: 200,
                                decoration: BoxDecoration(
                                  image: DecorationImage(
                                    image: AssetImage(
                                      cartprod.image.toString(),
                                    ),
                                    fit: BoxFit.cover,
                                  ),
                                  color: const Color.fromARGB(
                                    255,
                                    181,
                                    171,
                                    156,
                                  ),
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(20),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            right: 10,
                            bottom: 10,
                            child: IconButton(
                              onPressed: () {
                                product.addToCart(cartprod);

                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      "add to carted - ${cartprod.name}",
                                    ),
                                  ),
                                );
                              },
                              icon: Icon(
                                Icons.shopping_cart_outlined,
                                color: Color.fromARGB(255, 255, 255, 255),
                              ),
                            ),
                          ),

                          Consumer<FavouriteProvider>(
                            builder: (context, nihala, child) {
                              return IconButton(
                                onPressed: () {
                                  nihala.toggleFavourite(cartprod);
                                },
                                icon: Icon(
                                  nihala.isFavourite(cartprod)
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                  color: nihala.isFavourite(cartprod)
                                      ? Colors.red
                                      : Colors.black,
                                ),
                              );
                            },
                          ),

                          // Padding(
                          //   padding: const EdgeInsets.all(8.0),
                          //   child: Container(
                          //     width: 45,
                          //     height: 25,
                          //     decoration: BoxDecoration(
                          //       color: const Color.fromARGB(255, 28, 26, 26),
                          //       borderRadius: BorderRadius.circular(5),
                          //     ),
                          //     child: Center(
                          //       child: Text(
                          //         'New!',
                          //         style: TextStyle(color: Colors.white),
                          //       ),
                          //     ),
                          //   ),
                          // ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
