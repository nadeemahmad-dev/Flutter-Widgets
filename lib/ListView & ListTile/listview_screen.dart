import 'package:flutter/material.dart';

class ListViewScreen extends StatelessWidget {
  const ListViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('List View'),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: ListView(
        scrollDirection: Axis.vertical,
        children: [
          Container(
            width: double.maxFinite,
            height: 50,
            color: Colors.red,
            child: Center(child: Text('data')),
          ),
          Container(
            width: double.maxFinite,
            height: 50,
            color: Colors.orange,
            child: Center(child: Text('data')),
          ),
          Container(
            width: double.maxFinite,
            height: 50,
            color: Colors.cyan,
            child: Center(child: Text('data')),
          ),
          Container(
            width: double.maxFinite,
            height: 50,
            color: Colors.brown,
            child: Center(child: Text('data')),
          ),
          Container(
            width: double.maxFinite,
            height: 50,
            color: Colors.lightBlueAccent,
            child: Center(child: Text('data')),
          ),
          Container(
            width: double.maxFinite,
            height: 50,
            color: Colors.cyanAccent,
            child: Center(child: Text('data')),
          ),
          Container(
            width: double.maxFinite,
            height: 50,
            color: Colors.blueAccent,
            child: Center(child: Text('data')),
          ),
          Container(
            width: double.maxFinite,
            height: 50,
            color: Colors.deepPurpleAccent,
            child: Center(child: Text('data')),
          ),
          Container(
            width: double.maxFinite,
            height: 50,
            color: Colors.pinkAccent,
            child: Center(child: Text('data')),
          ),
          Container(
            width: double.maxFinite,
            height: 50,
            color: Colors.purpleAccent,
            child: Center(child: Text('data')),
          ),
          Container(
            width: double.maxFinite,
            height: 50,
            color: Colors.purple,
            child: Center(child: Text('data')),
          ),
          Container(
            width: double.maxFinite,
            height: 50,
            color: Colors.pink,
            child: Center(child: Text('data')),
          ),
          Container(
            width: double.maxFinite,
            height: 50,
            color: Colors.white70,
            child: Center(child: Text('data')),
          ),
          Container(
            width: double.maxFinite,
            height: 50,
            color: Colors.amber,
            child: Center(child: Text('data')),
          ),
          Container(
            width: double.maxFinite,
             height: 50,
            color: Colors.green,
            child: Center(child: Text('data')),
          ),
          Container(
            color: Colors.yellow,
             height: 50,
            child: Center(child: Text('data')),
          ),
          Container(
            width: double.maxFinite,
            height: 50,
            color: Colors.blue,
            child: Center(child: Text('data')),
          ),
        ],
      ),
    );
  }
}