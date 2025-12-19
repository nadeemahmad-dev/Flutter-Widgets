import 'package:flutter/material.dart';

class InteractiveViewerScreen extends StatelessWidget {
  const InteractiveViewerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Interactive Viewer'),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: InteractiveViewer(
  boundaryMargin: EdgeInsets.all(100),
  minScale: 0.5,
  maxScale: 3,
  child: GridView.count(
    crossAxisCount: 3,
    children: List.generate(
      100,
      (index) => Container(
        margin: EdgeInsets.all(4),
        color: Colors.blue[(index % 9 + 1) * 100],
      ),
    ),
  ),
)
        
    );
  }
}