import 'package:flutter/material.dart';
import 'package:my_first_app/model/provider_model.dart';
import 'package:my_first_app/model/recomended.dart';
import 'package:my_first_app/screens/cartpage.dart';
import 'package:my_first_app/screens/cartttt.dart';

class Productviewpage extends StatefulWidget {
  const Productviewpage({super.key, required this.viewprod});
  final Cartmodel viewprod;

  @override
  State<Productviewpage> createState() => _ProductviewpageState();
}

class _ProductviewpageState extends State<Productviewpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                height: 400,
                width: 400,
                child: Image.asset(widget.viewprod.image.toString(), fit: BoxFit.contain),
              ),
            ),

            Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25),
                    color: const Color.fromARGB(255, 248, 247, 247),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.star,
                              color: Color.fromARGB(255, 243, 209, 89),
                            ),
                            Icon(
                              Icons.star,
                              color: Color.fromARGB(255, 243, 209, 89),
                            ),
                            Icon(
                              Icons.star,
                              color: Color.fromARGB(255, 243, 209, 89),
                            ),
                            Icon(
                              Icons.star_half_outlined,
                              color: const Color.fromARGB(255, 168, 167, 159),
                            ),
                            SizedBox(width: 5),
                            Text(
                              '1.8k Views',
                              style: TextStyle(
                                color: const Color.fromARGB(255, 132, 142, 147),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Text(
                          widget.viewprod.name.toString(),
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 10),
                        Row(
                          children: [
                            Icon(Icons.currency_rupee),
                            Text(
                              widget.viewprod.price.toString(),
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Text(
                          'Description:',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                            Text(widget.viewprod.description.toString()),
                        SizedBox(height: 20),
                        Text(
                          'Size:',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 10),
                        Row(
                          children: [
                            Container(
                              height: 30,
                              width: 35,
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.black38),
                              ),
                              child: Center(
                                child: Text(
                                  'M',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black54,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 10),
                            Container(
                              height: 30,
                              width: 35,
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.black38),
                              ),
                              child: Center(
                                child: Text(
                                  'L',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black54,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 10),
                            Container(
                              height: 30,
                              width: 35,
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.black38),
                              ),
                              child: Center(
                                child: Text(
                                  'XL',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black54,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ElevatedButton(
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
                MaterialPageRoute(builder: (context) => cartpageeeee()),
              );
            },
            child: Text("Add To Cart"),
          ),
        ),
      ),
      //  Row(
      //   children: [
      //     Container(
      //       height: 70,
      //       width: 100,
      //       decoration: BoxDecoration(
      //         borderRadius: BorderRadius.circular(12),
      //         color: const Color.fromARGB(255, 0, 0, 0),
      //       ),
      //       child: Center(child: Icon(Icons.card_travel, color: Colors.white)),
      //     ),
      //     SizedBox(width: 20),
      //     Container(
      //       height: 70,
      //       width: 350,
      //       decoration: BoxDecoration(
      //         borderRadius: BorderRadius.circular(12),
      //         color: const Color.fromARGB(237, 10, 3, 1),
      //       ),
      //       child: Center(
      //         child: Text(
      //           'Buy Now',
      //           style: TextStyle(
      //             fontWeight: FontWeight.bold,
      //             color: Colors.white,
      //           ),
      //         ),
      //       ),
      //     ),
      //   ],
      // ),
    );
  }
}
