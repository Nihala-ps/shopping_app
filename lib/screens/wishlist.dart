// import 'package:flutter/material.dart';
// import 'package:my_first_app/model/wishlist_provider.dart';
// import 'package:provider/provider.dart';

// class Wishlist extends StatefulWidget {
//   const Wishlist({super.key});

//   @override
//   State<Wishlist> createState() => _WishlistState();
// }

// class _WishlistState extends State<Wishlist> {
//   @override
//   Widget build(BuildContext context) {
//     final wishlist = Provider.of<FavouriteProvider>(context);

//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Color.fromARGB(255, 20, 62, 83),
//         title: Text(
//           'Wishlist',
//           style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
//         ),
//       ),
//       body: ListView.builder(
//         shrinkWrap: true,
//         itemCount: wishlist.favouriteList.length,
//         itemBuilder: (context, index) {
//           print("length is --- ${wishlist.favouriteList.length}");
//           var vv = wishlist.favouriteList[index];
//           return Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Card(
//               child: ListTile(
//                 leading: Card(child:Image.network(vv.image.toString(),)),
//                 title: Text(vv.name.toString(),style: TextStyle(fontWeight: FontWeight.bold),),

//                 subtitle: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text('Price: ₹${vv.price} ',style: TextStyle(fontWeight: FontWeight.bold),
//                      ),
//                     //SizedBox(height: 10),
//                     //     Row(
//                     //       children: [
//                     //         Icon(
//                     //           Icons.star,
//                     //           color: const Color.fromARGB(255, 235, 196, 4),
//                     //         ),
//                     //         SizedBox(width: 5),
//                     //         Text(
//                     //           '4.6',
//                     //           style: TextStyle(
//                     //             color: const Color.fromARGB(255, 142, 137, 137),
//                     //           ),
//                     //         ),
//                     //       ],
//                     //     ),

//                     Row(mainAxisAlignment: MainAxisAlignment.end,
//                       children: [
//                         IconButton(
//                           onPressed: () {
//                             context.read<FavouriteProvider>().removewishlist(vv);

//                           },
//                           icon: Icon(Icons.favorite,color: Colors.red,),
//                         ),

//                       ],
//                     ),

//                   ],
//                 ),
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:my_first_app/model/wishlist_provider.dart';
import 'package:provider/provider.dart';

class FavouriteScreen extends StatelessWidget {
  const FavouriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<FavouriteProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text("My Favourites")),

      body: provider.favouriteList.isEmpty
          ? Center(child: Text("No Favourite Products"))
          : ListView.builder(
              itemCount: provider.favouriteList.length,

              itemBuilder: (context, index) {
                final product = provider.favouriteList[index];

                return Card(
                  child: ListTile(
                    leading: Image.asset(product.image.toString(), fit: BoxFit.contain),

                    title: Text(product.name.toString()),

                    subtitle: Text("₹${product.price}"),

                    trailing: IconButton(
                      onPressed: () {
                        provider.toggleFavourite(product);
                      },
                      icon: Icon(Icons.favorite, color: Colors.red),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
