import 'package:flutter/material.dart';

class GridViewScreen extends StatelessWidget {
  const GridViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Grid View'),
        centerTitle: true,
        backgroundColor: Colors.amber,
      ),
      body: GridView(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
        scrollDirection: Axis.horizontal,
        children: [
          Container(
            height: 200,
            width:100,
            color: Colors.red,
          ),
          Container(
            height: 200,
            width:100,
            color: Colors.green,
          ),
          Container(
            height: 200,
            width:100,
            color: Colors.pink,
          ),
          Container(
            height: 200,
            width:100,
            color: Colors.deepOrange,
          ),
          Container(
            height: 200,
            width:100,
            color: Colors.amber,
          ),
          Container(
            height: 200,
            width:100,
            color: Colors.pinkAccent,
          ),
          Container(
            height: 200,
            width:100,
            color: Colors.blueAccent,
          ),
          Container(
            height: 200,
            width:100,
            color: Colors.blue,
          ),
        ],
      ),
    );
  }
}