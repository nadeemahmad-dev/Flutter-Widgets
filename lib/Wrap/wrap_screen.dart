import 'package:flutter/material.dart';

class WrapScreen extends StatelessWidget {
  const WrapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Wrap Widget Screen'),
      ),
      body: Wrap(
        direction: Axis.vertical,
        spacing: 20,
        runSpacing: 10,
        children: [
          Chip(label: Text("Pizza")),
    Chip(label: Text("Burger")),
    Chip(label: Text("Pasta")),
    Chip(label: Text("Fries")),
    Chip(label: Text("Ice Cream")),
    Chip(label: Text("Sushi")),
    Container(
      alignment: Alignment.center,
      height: 100,
      width: 100,
      color: Colors.red,
      child: Text('data'),
    ),
    Container(
      alignment: Alignment.center,
      height: 100,
      width: 100,
      color: Colors.red,
      child: Text('data'),
    ),
    Container(
      alignment: Alignment.center,
      height: 100,
      width: 100,
      color: Colors.red,
      child: Text('data'),
    ),
    Container(
      alignment: Alignment.center,
      height: 100,
      width: 100,
      color: Colors.red,
      child: Text('data'),
    ),
    Container(
      alignment: Alignment.center,
      height: 100,
      width: 100,
      color: Colors.red,
      child: Text('data'),
    ),
    Container(
      alignment: Alignment.center,
      height: 100,
      width: 100,
      color: Colors.red,
      child: Text('data'),
    ),
    Container(
      alignment: Alignment.center,
      height: 100,
      width: 100,
      color: Colors.red,
      child: Text('data'),
    ),
        ],
      ),
    );
  }
}