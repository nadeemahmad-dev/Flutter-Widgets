import 'package:flutter/material.dart';

class ExpansionTileScreen extends StatelessWidget {
  const ExpansionTileScreen({super.key});
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Expension Tile'),
        centerTitle: true,
        backgroundColor: Colors.deepOrange,
      ),
      body: ListView(
        children: [
          ExpansionTile(
            leading: Icon(Icons.account_circle),
            title: Text("User Info"),
            subtitle: Text("Tap to expand"),
            children: [
              ListTile(title: Text("Nadeem Ahmad,")),
              ListTile(title: Text("nadeem@gmail.com")),
            ],
          ),
          ExpansionTile(
            leading: Icon(Icons.settings),
            title: Text("Settings"),
            children: [
              SwitchListTile(
                title: Text("Enable Notifications"),
                value: true,
                onChanged: (val) {},
              ),
              ListTile(title: Text("Privacy Policy")),
            ],
          ),
        ],
      ),
    );
  }
}
