import 'package:flutter/material.dart';

class NestedColumnScreen extends StatelessWidget {
  const NestedColumnScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Nested Column'),
        centerTitle: true,
        backgroundColor: Colors.red,
      ),
      body: Column(
        children: [
          Container(
            width: 200,
            height: 200,
            color: Colors.green,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Container(
            width: 80,
            height: 80,
            color: Colors.white,
          ),Container(
            width: 80,
            height: 80,
            color: Colors.blue,
          ),
              ],
            ),
          ),
          
          Container(
            width: 200,
            height: 200,
            color: Colors.pink,
          ),
          
          Container(
            width: 200,
            height: 200,
            color: Colors.amber,
          ),
          
        ],
      ),
    );
  }
}