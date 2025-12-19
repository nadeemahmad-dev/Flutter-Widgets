import 'package:flutter/material.dart';

class ListViewSepratorScreen extends StatelessWidget {
  const ListViewSepratorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('List View Seprated'),
        centerTitle: true,
        backgroundColor: Colors.red,
      ),
      body: ListView.separated(itemBuilder: (context, index){
        return ListTile(
          tileColor: Colors.blue,
          leading: CircleAvatar(),
          trailing: Icon(Icons.add),
          title: Text('Nadeem Ahmad'),
          subtitle: Text('Flutter Developer'),
        );
      }, separatorBuilder: (context, index){
        return SizedBox(height: 10,);
      }, itemCount: 20),
    );
  }
}