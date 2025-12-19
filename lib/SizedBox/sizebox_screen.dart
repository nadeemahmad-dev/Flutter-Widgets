import 'package:flutter/material.dart';

class SizedBoxScreen extends StatelessWidget {
  const SizedBoxScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('SizedBox Screen'),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text('Nadeem Ahamd', style: TextStyle(fontWeight: FontWeight.bold),),
          SizedBox(height: 10,),
          Text('Flutter Developer', style: TextStyle(fontWeight: FontWeight.bold),)
        ],
      ),
    );
  }
}