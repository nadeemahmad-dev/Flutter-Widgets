import 'package:flutter/material.dart';

class DrawerScreen1 extends StatelessWidget {
  const DrawerScreen1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black38,
        title: const Text(
          'Drawer Screen 1',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        iconTheme: IconThemeData(color: Colors.white),
      ),
      drawer: Drawer(
        backgroundColor: Colors.white.withOpacity(0.1),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: UserAccountsDrawerHeader(
                decoration: BoxDecoration(
                  color: Colors.transparent,
                ),
                accountName: Text("Nadeem Ahmad"),
                accountEmail: Text("nadeemahmadmaitla@gmail.com"),
                currentAccountPicture: CircleAvatar(
                  backgroundImage: AssetImage("assets/images/image1.jpg"),
                ),
                margin: EdgeInsets.zero, 
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home, color: Colors.white),
              title: const Text('Home', style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            Divider(color: Colors.white.withOpacity(0.2)),
            ListTile(
              leading: const Icon(Icons.account_circle_sharp, color: Colors.white),
              title: const Text('Profile', style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            Divider(color: Colors.white.withOpacity(0.2)),
            ListTile(
              leading: const Icon(Icons.notifications, color: Colors.white),
              title: const Text('Notification', style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            Divider(color: Colors.white.withOpacity(0.2)),
            ListTile(
              leading: const Icon(Icons.settings, color: Colors.white),
              title: const Text(
                'Settings',
                style: TextStyle(color: Colors.white),
              ),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            Divider(color: Colors.white.withOpacity(0.2)),
            ListTile(
              leading: const Icon(Icons.contact_mail, color: Colors.white),
              title: const Text(
                'Contact Us',
                style: TextStyle(color: Colors.white),
              ),
              onTap: () {
                Navigator.pop(context);
              },
            ),
             Divider(color: Colors.white.withOpacity(0.2)),
            ListTile(
              leading: const Icon(Icons.sunny, color: Colors.white),
              title: const Text(
                'Theme',
                style: TextStyle(color: Colors.white),
              ),
              onTap: () {
                Navigator.pop(context);
              },
            ),
             Divider(color: Colors.white.withOpacity(0.2)),
          ],
        ),
      ),
      body: SizedBox(
        height: double.infinity,
        width: double.infinity,
        child: Image.asset('assets/images/image1.jpg', fit: BoxFit.cover),
      ),
    );
  }
}
