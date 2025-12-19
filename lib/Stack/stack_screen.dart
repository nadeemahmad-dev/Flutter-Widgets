import 'package:flutter/material.dart';

class StackScreen extends StatelessWidget {
  const StackScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Stack Screen'),
        centerTitle: true,
      ),
      body: Stack(children: [
        Positioned(
          top: 20,
          left: 30,
          child: Container(
            width: 300,
            height:300,
            color: Colors.red,
          ),
        ),
        Positioned(
          top: 20,
          left: 30,
          child: Container(
            width: 200,
            height:200,
            color: Colors.green,
          ),
        ),
        Positioned(
         
         right: 100,
          child: Container(
            width: 150,
            height:150,
            color: Colors.blue,
          ),
        ),
       
        
      ],),
    );
  }
}