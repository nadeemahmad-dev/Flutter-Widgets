import 'package:flutter/material.dart';

class ExpendedScreen extends StatelessWidget {
  const ExpendedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Expended Screen'),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          Container(
            height: 100,
            width: double.maxFinite,
            color: Colors.red,
          ),
          Expanded(
            child: Container(
              alignment: Alignment.center,
              color: Colors.green,
              child: Text('Expended Container', style: TextStyle(fontWeight: FontWeight.bold),),
            ),
          ),
          Container(
            height: 100,
            width: double.maxFinite,
            color: Colors.pink,
          ),
        ],
      ),
    );
  }
}