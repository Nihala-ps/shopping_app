import 'package:flutter/material.dart';
import 'package:my_first_app/screens/bottom_navigbar.dart';
import 'package:my_first_app/screens/home.dart';
import 'package:my_first_app/screens/registerpage.dart';

class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _LoginpageState();
}

class _LoginpageState extends State<Loginpage> {
    bool flutterSelected = false;

  final formkey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 20, 62, 83),
      body: Form(
        key: formkey,
        child: Padding(
          padding: const EdgeInsets.only(left: 20, right: 20),
          child: Column(
            children: [
              Center(
                child: Padding(
                  padding: const EdgeInsets.only(top: 120),
                  child: Text(
                    'Login',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blueGrey,
                      fontSize: 70,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: const Color.fromARGB(255, 204, 208, 212),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextFormField(
                      controller: emailController,
                      decoration: InputDecoration(
                        labelText: 'Email',
                        hintText: 'Enter your email',
                        border: InputBorder.none,
                      ),
                      validator: (value) {
                        if (value == null || !value.contains('@')) {
                          return 'Enter a valid email';
                        }
                        return null;
                      },
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: const Color.fromARGB(255, 204, 208, 212),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextFormField(
                      controller: passwordController,
                      decoration: InputDecoration(
                        labelText: 'password',
                        border: InputBorder.none,
                      ),
                      validator: (value) {
                        if (value == null || value.length < 6) {
                          return 'password must be 6 characters';
                        }
                        return null;
                      },
                    ),
                  ),
                ),
              ), SizedBox(height: 5),

                  Row(mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Checkbox(
                        hoverColor: Colors.white,
                        value: flutterSelected,
                        onChanged: (value) {
                          setState(() {
                            flutterSelected = value!;
                          });
                        },
                      ),
                      Text(
                        "Save password",
                        style: TextStyle(
                          color: const Color.fromARGB(255, 214, 212, 207),
                        ),
                      ),
                    ],
                  ),
                  
              SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(
                    double.infinity,
                    50,
                  ), // Minimum width and height
                  fixedSize: Size(double.infinity, 55),
                ),
                onPressed: () {
                  if (formkey.currentState!.validate()) {
                    print('Login Successful');

                    print(emailController.text);

                    print(passwordController.text);
                  }
                },

                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Navig()),
                    );
                  },
                  child: Text(
                    'Login',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blueGrey,
                      fontSize: 20,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),

              TextButton(
                onPressed: () {},
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Registerpage()),
                    );
                  },
                  child: Row(mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Dont have an account?',
                        style: TextStyle(
                          color: const Color.fromARGB(255, 158, 166, 170),
                        ),
                      ),SizedBox(width: 5,),
                      Text(
                        'Register',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: const Color.fromARGB(255, 220, 226, 231),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
