import 'package:flutter/material.dart';

class GridViewBuilderScreen extends StatelessWidget {
  const GridViewBuilderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('GridViewBuilder'),
        backgroundColor: Colors.red,
        centerTitle: true,
      ),
      body: GridView.builder(
        scrollDirection: Axis.vertical,
        itemCount: 20,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        mainAxisSpacing: 2,
        crossAxisSpacing: 2,
        crossAxisCount: 3), 
        itemBuilder: (context, index){
          return Container(
            color: index%2==0? Colors.amber: Colors.black
          );
        }),
    );
  }
}