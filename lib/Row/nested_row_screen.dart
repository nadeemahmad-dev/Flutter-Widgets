import 'package:flutter/material.dart';

class NestedRowScreen extends StatelessWidget {
  const NestedRowScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Multi Row Screen'),
        centerTitle: true,
        backgroundColor: Colors.lightBlue,
      ),
      body: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
              height: 70,
              padding: EdgeInsets.all(2),
              alignment: Alignment.center,
              color: Colors.green,
              child: Text('R1 Conatiner 1'),
            ),
              Container(
              height: 70,
              padding: EdgeInsets.all(2),
              alignment: Alignment.center,
              color: Colors.amber,
              child: Text('R1 Conatiner 2'),
            ),
            ],
          ),
          Row(
            children: [
              Container(
              height: 70,
              padding: EdgeInsets.all(2),
              alignment: Alignment.center,
              color: Colors.red,
              child: Text('R2 Conatiner 1'),
            ),
              Container(
              height: 70,
              padding: EdgeInsets.all(2),
              alignment: Alignment.center,
              color: Colors.pink,
              child: Text('R2 Conatiner 2'),
            ),
            ],
          )
        ],
      ),
    );
  }
}