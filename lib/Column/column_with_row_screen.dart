import 'package:flutter/material.dart';

class ColumnWithRowScreen extends StatelessWidget {
  const ColumnWithRowScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Row inside Column'),
        centerTitle: true,
        backgroundColor: Colors.amber,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Column(
                children: [
                Container(
            width: 200,
            height: 200,
            color: Colors.red,
          ),
          Container(
            width: 200,
            height: 200,
            color: Colors.blue,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Container(
                  height: 90,
                  width: 90,
                  color: Colors.amberAccent,
                ),
                Container(
                  height: 90,
                  width: 90,
                  color: Colors.deepPurple,
                ),
              ],
            ),
          ),
          Container(
            width: 200,
            height: 200,
            color: Colors.green,
          ),
                ],
              ),
              Column(
                children: [
                Container(
            width: 200,
            height: 200,
            color: Colors.pink,
          ),
          Container(
            width: 200,
            height: 200,
            color: Colors.white
          ),
          Container(
            width: 200,
            height: 200,
            color: Colors.black,
          ),
                ],
              )
            ],
          ),
        ],
      ),
    );
  }
}