import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:my_first_app/screens/bottom_navigbar.dart';
import 'package:my_first_app/screens/home.dart';

class Confirmpage extends StatefulWidget {
  const Confirmpage({super.key});

  @override
  State<Confirmpage> createState() => _ConfirmpageState();
}

class _ConfirmpageState extends State<Confirmpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 192, 225, 193),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.only(top: 190),
          child: Column(
            children: [
              Lottie.network(
                'https://lottie.host/710242af-856b-4680-bbe6-07209c7c1596/goIRPEaCan.json',
                width: 200,
                height: 200,
              ),
              Text(
                'Successful! ',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                  fontSize: 25,
                ),
              ),
              SizedBox(height: 10),
              Text(
                'Your order has been placed successfully.',
                style: TextStyle(
                  color: const Color.fromARGB(255, 102, 148, 103),
                ),
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>Navig()));
                },
                child: Text(
                  "back to home",
                  style: TextStyle(color: Colors.green,fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
