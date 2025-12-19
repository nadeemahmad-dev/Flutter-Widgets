import 'package:flutter/material.dart';

class AppBarScreen extends StatelessWidget {
  const AppBarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('WhatsApp', style: TextStyle(fontSize: 25, color: Colors.green, fontWeight: FontWeight.bold),),
        actions: [
          Icon(Icons.camera_alt),
          SizedBox(width: 10,),
          PopupMenuButton<String>(
            
            itemBuilder: (BuildContext context) {
           return [ 
            PopupMenuItem(child: Text('New group')),
            PopupMenuItem(child: Text('New community')),
            PopupMenuItem(child: Text('New Broadcast lists')),
            PopupMenuItem(child: Text('Linked devices')),
            PopupMenuItem(child: Text('Starred')),
            PopupMenuItem(child: Text('Read all')),
            PopupMenuItem(child: Text('Settings')),

            ];
            
          },)
        ],
      ),
    );
  }
}