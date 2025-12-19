import 'package:flutter/material.dart';

class IconsScreen extends StatelessWidget {
  const IconsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Icons Screen'),
        centerTitle: true,
        backgroundColor: Colors.purple,
      ),
      body: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(Icons.label, size: 23,color: Colors.amber,),
          Icon(Icons.laptop, size: 23,color: Colors.red,),
          IconButton(onPressed: (){}, icon: Icon(Icons.favorite_border_outlined, color: Colors.grey,))
        ],
      ),
    );
  }
}