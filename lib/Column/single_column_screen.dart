import 'package:flutter/material.dart';

class SingleColumnScreen extends StatelessWidget {
  const SingleColumnScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Single Column'),
        centerTitle: true,
        backgroundColor: Colors.amber,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 200,
            height: 200,
            color: Colors.red,
          ),
          Container(
            width: 200,
            height: 200,
            color: Colors.blue
          ),
          Container(
            width: 200,
            height: 200,
            color: Colors.green,
          ),
        ],
      ),
    );
  }
}