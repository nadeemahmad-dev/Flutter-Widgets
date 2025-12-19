import 'package:flutter/material.dart';

class AspectRatioScreen extends StatelessWidget {
  const AspectRatioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: const Text('Aspect Ratio Example'),
      ),
      body: Column(
        children: [
          AspectRatio(
            aspectRatio: 10 / 5,
            child: Container(
              color: Colors.blue,
              child: Center(child: Text('10:5 Aspect Ratio')),
            ),
          ),
          SizedBox(height: 20),
          AspectRatio(
            aspectRatio: 4 / 3,
            child: Container(
              color: Colors.red,
              child: Image.asset('assets/images/image1.jpg', fit: BoxFit.cover),
            ),
          ),
        ],
      ),
    );
  }
}