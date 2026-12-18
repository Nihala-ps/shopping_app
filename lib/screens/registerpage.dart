import 'package:flutter/material.dart';
import 'package:my_first_app/screens/loginpage.dart';

class Registerpage extends StatefulWidget {
  const Registerpage({super.key});

  @override
  State<Registerpage> createState() => _RegisterpageState();
}

class _RegisterpageState extends State<Registerpage> {
  bool flutterSelected = false;
  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final pincodeController = TextEditingController();
  final dobController = TextEditingController();
  String selectedGender = "Male";
  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    pincodeController.dispose();
    dobController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 20, 62, 83),
      body: Padding(
        padding: const EdgeInsets.only(left: 20, right: 20),
        child: Form(
          key: formKey,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Center(
                    child: Text(
                      'Register',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.blueGrey,
                        fontSize: 60,
                      ),
                    ),
                  ),
                  SizedBox(height: 40),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: const Color.fromARGB(255, 204, 208, 212),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(4),
                      child: TextFormField(
                        controller: nameController,
                        decoration: InputDecoration(
                          labelText: 'Name',
                          hintText: 'Enter your name',
                          border: InputBorder.none,
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your name';
                          }
                          return null;
                        },
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  // Email
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: const Color.fromARGB(255, 204, 208, 212),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(4),
                      child: TextFormField(
                        controller: emailController,
                        decoration: const InputDecoration(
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

                  const SizedBox(height: 15),

                  // Phone
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: const Color.fromARGB(255, 204, 208, 212),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(4),
                      child: TextFormField(
                        controller: phoneController,
                        keyboardType: TextInputType.phone,
                        decoration: const InputDecoration(
                          labelText: 'Phone Number',
                          border: InputBorder.none,
                        ),
                        validator: (value) {
                          if (value == null || value.length != 10) {
                            return 'Enter 10 digit phone number';
                          }
                          return null;
                        },
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  // Password
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: const Color.fromARGB(255, 204, 208, 212),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(4),
                      child: TextFormField(
                        controller: passwordController,
                        obscureText: true,
                        decoration: const InputDecoration(
                          labelText: 'Password',
                          border: InputBorder.none,
                        ),
                        validator: (value) {
                          if (value == null || value.length < 6) {
                            return 'Password must be 6 characters';
                          }
                          return null;
                        },
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: RadioListTile<String>(
                          hoverColor: Colors.white,
                          title: const Text(
                            "Male",
                            style: TextStyle(color: Colors.white),
                          ),
                          value: "Male",
                          groupValue: selectedGender,
                          onChanged: (value) {
                            setState(() {
                              selectedGender = value!;
                            }
                            );
                          },
                        ),
                      ),
                      Expanded(
                        child: RadioListTile<String>(
                          hoverColor: Colors.white,
                          title: const Text(
                            "Female",
                            style: TextStyle(color: Colors.white),
                          ),
                          value: "Female",
                          groupValue: selectedGender,
                          onChanged: (value) {
                            setState(() {
                              selectedGender = value!;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: RadioListTile<String>(
                          hoverColor: Colors.white,
                          title: const Text(
                            "Other",
                            style: TextStyle(color: Colors.white),
                          ),
                          value: "Other",
                          groupValue: selectedGender,
                          onChanged: (value) {
                            setState(() {
                              selectedGender = value!;
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: const Color.fromARGB(255, 204, 208, 212),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(4),
                            child: TextFormField(
                              controller: dobController,

                              decoration: InputDecoration(
                                labelText: 'DOB',
                                border: InputBorder.none,
                              ),
                              validator: (value) {
                                if (value == null || value.length < 6) {
                                  return 'Enter a valid date (DD-MM-YYYY)';
                                }
                                return null;
                              },
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 15),
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: const Color.fromARGB(255, 204, 208, 212),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(4),
                            child: TextFormField(
                              controller: pincodeController,

                              decoration: InputDecoration(
                                labelText: 'Pincode',
                                border: InputBorder.none,
                              ),
                              validator: (value) {
                                if (value == null || value.length < 6) {
                                  return 'must be 6 charecter';
                                }
                                return null;
                              },
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),

                  Row(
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
                        "Agree with Terms & Conditions",
                        style: TextStyle(
                          color: const Color.fromARGB(255, 214, 212, 207),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(double.infinity, 50),
                      fixedSize: Size(double.infinity, 55),
                    ),
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => Loginpage()),
                        );
                        // print('Registration Successful');
                        // print(nameController.text);
                        // print(emailController.text);
                        // print(phoneController.text);
                        // print(passwordController.text);
                      }
                    },
                    child: Text(
                      'Register',
                      style: TextStyle(
                        color: const Color.fromARGB(255, 10, 49, 69),
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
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
                          MaterialPageRoute(builder: (context) => Loginpage()),
                        );
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Already have an account?',
                            style: TextStyle(
                              color: const Color.fromARGB(255, 147, 157, 164),
                            ),
                          ),
                          SizedBox(width: 5),
                          Text(
                            'Login',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: const Color.fromARGB(255, 233, 236, 239),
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
        ),
      ),
    );
  }
}
