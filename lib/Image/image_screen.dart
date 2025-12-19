import 'package:flutter/material.dart';

class ImageScreen extends StatelessWidget {
  const ImageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Image Screen'),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: Column(
        children: [
         Container(
          height: 200,
          width: double.maxFinite,
          decoration: BoxDecoration(
            image: DecorationImage(image: AssetImage('assets/images/image1.jpg'), 
            fit: BoxFit.cover
            ),
          ),
         ),
         Container(
          height: 200,
          width: double.maxFinite,
          decoration: BoxDecoration(
            image: DecorationImage(image: AssetImage('assets/images/image 2.png'), 
            fit: BoxFit.cover
            ),
          ),
         ),
        ],
      ),
    );
  }
}