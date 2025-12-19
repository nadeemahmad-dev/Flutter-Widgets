import 'package:flutter/material.dart';

class MediaQueryScreen extends StatelessWidget {
  const MediaQueryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size=MediaQuery.of(context).size;
    final heigth= size.height;
    final width= size.width;
    final orientation = MediaQuery.of(context).orientation;
    final padding = MediaQuery.of(context).padding; // status bar, notch
    final textScale = MediaQuery.of(context).textScaleFactor;
    return Scaffold(
      appBar: AppBar(
        title: Text('Media Query'),
        backgroundColor: Colors.amber,
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text('Screen Size is $size'),
          Text('Screen height is $heigth'),
          Text('Screen width is $width'),
          Text("Orientation: $orientation"),
          Text("Status bar height: ${padding.top}"),
          Text("Text Scale Factor: $textScale"),
          
        ],
      ),
    );
  }
}