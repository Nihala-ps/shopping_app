import 'package:flutter/material.dart';
import 'package:my_first_app/model/cart_provider.dart';
import 'package:my_first_app/screens/checkoutpage.dart';
import 'package:provider/provider.dart';

class cartpageeeee extends StatefulWidget {
  const cartpageeeee({super.key});

  @override
  State<cartpageeeee> createState() => _cartpageeeeeState();
}

class _cartpageeeeeState extends State<cartpageeeee> {
  @override
  Widget build(BuildContext context) {
    final producttt = Provider.of<CartProvider>(context);

    return Scaffold(
      body: ListView.builder(
        shrinkWrap: true,
        itemCount: producttt.cartItems.length,
        itemBuilder: (context, index) {
          print("length is --- ${producttt.cartItems.length}");
          var vv = producttt.cartItems[index];
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Card(
              child: ListTile(     
                leading: Card(child:Image.asset(vv.image.toString(), fit: BoxFit.contain)),
                title: Text(vv.name.toString(),style: TextStyle(fontWeight: FontWeight.bold),),
                
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Price: ₹${vv.price} ',style: TextStyle(fontWeight: FontWeight.bold),),
                    Row(
                      children: [
                        IconButton(
                          onPressed: () {
                            context.read<CartProvider>().decrementQuantity(vv);
                          },
                          icon: Icon(Icons.remove),
                        ),
                        Text('${vv.quantity}'),
                        IconButton(
                          onPressed: () {
                            context.read<CartProvider>().incrementQuantity(vv);
                          },
                          icon: Icon(Icons.add),
                        ),
                      ],
                    ),
                    
                    
                  ],
                ),
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text('TOTAL :',style: TextStyle(fontWeight: FontWeight.bold),),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(' ${producttt.totalPrice}',style: TextStyle(fontWeight: FontWeight.bold),
            )
            ,
          ), ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Color.fromARGB(255, 20, 62, 83),
            foregroundColor: Colors.white,
            disabledBackgroundColor: Colors.grey,
            disabledForegroundColor: Colors.black38,
            shadowColor: Colors.black,
            surfaceTintColor: Colors.amber,

            elevation: 8,
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
            minimumSize: const Size(200, 50),
            fixedSize: const Size(220, 55),
          ),
          onPressed: () {},
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Checkoutpage()),
              );
            },
            child: Text("CheckOut"),
          ),
        ),
        ],
      ),

    );
  }
}
