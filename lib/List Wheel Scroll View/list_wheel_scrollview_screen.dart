import 'package:flutter/material.dart';

class ListWheelScrollViewScreen extends StatelessWidget {
  const ListWheelScrollViewScreen({super.key});
  

  @override
  Widget build(BuildContext context) {
    final List<String> networkImages = [
  "https://picsum.photos/id/237/200/200",
  "https://picsum.photos/id/238/200/200",
  "https://picsum.photos/id/239/200/200",
  "https://picsum.photos/id/240/200/200",
  "https://picsum.photos/id/241/200/200",
  "https://picsum.photos/id/242/200/200",
];

    return Scaffold(
      appBar: AppBar(
        title: Text('List Wheel Scroll View '),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: ListWheelScrollView(
        
        itemExtent: 100.0, 
        children: [
          for(int i=0; i<networkImages.length; i++)
           Container(
          
            width: 300,
            child: Image.network(networkImages[i], fit: BoxFit.fill,))
        ]),
    );
  }
}