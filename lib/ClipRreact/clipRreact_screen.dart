import 'package:flutter/material.dart';

class ClipRreactScreen extends StatelessWidget {
  const ClipRreactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('CLipRreact'),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),
      body: Center(
        child: SizedBox(
          height: 480,
          width: 400,
          child: ClipRRect(
            borderRadius: BorderRadius.only(bottomLeft: Radius.elliptical(200, 150) ,topLeft: Radius.circular(120), bottomRight: Radius.elliptical(90, 120)),
            child: Image.asset('assets/images/image1.jpg'),
          ),
        ),
      ),
    );
  }
}