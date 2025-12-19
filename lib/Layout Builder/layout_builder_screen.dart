import 'package:flutter/material.dart';

class LayoutBuilderScreen extends StatelessWidget {
  const LayoutBuilderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Layout Builder'),
        backgroundColor: Colors.red,
        centerTitle: true,
      ),
      body: LayoutBuilder(
        
        builder: (context, constraints){
        int crossAxisCount = constraints.maxWidth < 600 ? 2 : 4;
        return GridView.builder(
          itemCount: 15,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount), 
          itemBuilder: (context, index){
            return Container(
              color: Colors.amber[100*(index%15)],
              child: Text('Container $index'),
            );
          });
      })
      );
    
  }
}