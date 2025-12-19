import 'package:flutter/material.dart';

class ListViewBUilderScreen extends StatelessWidget {
  const ListViewBUilderScreen({super.key});
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('List View Builder'),
        centerTitle: true,
        backgroundColor: Colors.deepOrange,
      ),
      body: ListView.builder(
        itemCount: 20,
        itemBuilder: (context, index){
        return Container(
          height: 50,
          color: index%2==0? Colors.amber: Colors.blue,
          child: Text('Data'),
        );
      }),
    );
  }
}