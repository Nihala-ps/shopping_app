import 'package:flutter/material.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  tags(IconData icon, String text, IconData icons) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(icon, color: Color.fromARGB(255, 20, 62, 83)),
            SizedBox(width: 10),
            Text(text),
          ],
        ),
        Icon(icons, color: Color.fromARGB(255, 20, 62, 83)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 20, 62, 83),
        title: Text(
          'Profile',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 50,
                    decoration: BoxDecoration(border: Border.all()),
                    child: Center(
                      child: Text(
                        'Orders',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Container(
                    height: 50,
                    decoration: BoxDecoration(border: Border.all()),
                    child: Center(
                      child: Text(
                        'Wishlist',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 50,
                    decoration: BoxDecoration(border: Border.all()),
                    child: Center(
                      child: Text(
                        'Coupons',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Container(
                    height: 50,
                    decoration: BoxDecoration(border: Border.all()),
                    child: Center(
                      child: Text(
                        'Help Center',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 30),
            Text(
              'Account Settings',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: Color.fromARGB(255, 20, 62, 83),
              ),
            ),
            SizedBox(height: 30),

            tags(Icons.notifications, 'Notifications', Icons.chevron_right),
            SizedBox(height: 20),
            tags(Icons.settings, 'Settings', Icons.chevron_right),
            SizedBox(height: 20),
            tags(
              Icons.help_outline_outlined,
              'Help Center',
              Icons.chevron_right,
            ),
            SizedBox(height: 20),

            Divider(thickness: 1),

            SizedBox(height: 10),
            Text(
              'Logout',
              style: TextStyle(
                color: const Color.fromARGB(255, 224, 53, 41),
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
