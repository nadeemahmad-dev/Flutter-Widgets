import 'package:flutter/material.dart';

class SingleRowScreen extends StatelessWidget {
  const SingleRowScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Row Widget'),
        centerTitle: true,
        backgroundColor: Colors.orange,),
        body: Row(
          children: [
            Container(
              height: 70,
              padding: EdgeInsets.all(20),
              alignment: Alignment.center,
              color: Colors.green,
              child: Text('Conatiner 1'),
            ),
            Container(
              height: 70,
              padding: EdgeInsets.all(20),
              alignment: Alignment.center,
              color: Colors.black12,
              child: Text('Conatiner 2'),
            ),
            Container(
              padding: EdgeInsets.all(20),
              height: 70,
              color: Colors.blue,
              alignment: Alignment.center,
              child: Text('Conatiner 3'),
            ),
          ],
        ),
    
    );
  }
}