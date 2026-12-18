import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:my_first_app/model/cart_provider.dart';
import 'package:my_first_app/screens/confirmpage.dart';
import 'package:my_first_app/screens/home.dart';
import 'package:provider/provider.dart';

class Checkoutpage extends StatefulWidget {
  const Checkoutpage({super.key});

  @override
  State<Checkoutpage> createState() => _CheckoutpageState();
}

class _CheckoutpageState extends State<Checkoutpage> {
  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final addressController = TextEditingController();
  final cityController = TextEditingController();
  String selectedPayment = "Gpay";
  @override
  void dispose() {
    nameController.dispose();
    addressController.dispose();
    cityController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final producttt = Provider.of<CartProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            'CHECKOUT',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 34, 47, 70),
        leading: GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => Homepage()),
            );
          },
          child: Icon(Icons.arrow_back, color: Colors.white),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Shipping Address',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: const Color.fromARGB(255, 9, 30, 40),
                  ),
                ),
                SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  height: 250,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black26),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      children: [
                        TextFormField(
                          controller: nameController,
                          decoration: InputDecoration(
                            labelText: 'Name',
                            hintText: 'Enter your name',
                            border: UnderlineInputBorder(),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your name';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 10),
                        TextFormField(
                          controller: addressController,
                          decoration: InputDecoration(
                            labelText: 'Address',
                            hintText: 'Enter your Address',
                            border: UnderlineInputBorder(),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your name';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 10),
                        TextFormField(
                          controller: cityController,
                          decoration: InputDecoration(
                            labelText: 'Street',
                            hintText: 'Enter your Street name',
                            border: UnderlineInputBorder(),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your name';
                            }
                            return null;
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'Payment',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: const Color.fromARGB(255, 16, 37, 47),
                  ),
                ),

                SizedBox(height: 10),
                Container(
                  height: 150,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black26),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      RadioListTile<String>(
                        hoverColor: const Color.fromARGB(255, 157, 157, 164),
                        title: const Text(
                          "Gpay",
                          style: TextStyle(
                            color: Color.fromARGB(255, 9, 17, 45),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        value: "gpay",
                        groupValue: selectedPayment,
                        onChanged: (value) {
                          setState(() {
                            selectedPayment = value!;
                          });
                        },
                      ),
                      RadioListTile<String>(
                        hoverColor: const Color.fromARGB(255, 157, 157, 164),
                        title: const Text(
                          "PhonePay",
                          style: TextStyle(
                            color: Color.fromARGB(255, 9, 17, 45),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        value: "phonepay",
                        groupValue: selectedPayment,
                        onChanged: (value) {
                          setState(() {
                            selectedPayment = value!;
                          });
                        },
                      ),
                      RadioListTile<String>(
                        hoverColor: const Color.fromARGB(255, 157, 157, 164),
                        title: Text(
                          "Cash On Delivery",
                          style: TextStyle(
                            color: Color.fromARGB(255, 9, 17, 45),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        value: "cashon delivery",
                        groupValue: selectedPayment,
                        onChanged: (value) {
                          setState(() {
                            selectedPayment = value!;
                          });
                        },
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 150),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            minimumSize: Size(double.infinity, 50),
            fixedSize: Size(double.infinity, 55),
            backgroundColor: const Color.fromARGB(255, 13, 45, 68),
          ),
          onPressed: () {
            if (formKey.currentState!.validate()) {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Confirmpage()),
              );
              // print('Confirmation Successful');
              // print(nameController.text);
              //  print(addressController.text);
              // print(cityController.text);
              // print(passwordController.text);
            }
          },
          child: Text(
            'Pay Now  ${producttt.totalPrice}',
            style: TextStyle(
              color: const Color.fromARGB(255, 235, 238, 240),
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
        ),
      ),
    );
  }
}
