import 'package:flutter/material.dart';

class NestesListViewScreen extends StatelessWidget {
  const NestesListViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Nested ListView'),
        backgroundColor: Colors.amber,
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            flex: 1,
            child: ListView.builder(
              itemCount: 20,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index){
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Container(
                    padding: EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: BoxBorder.all(
                        color: index<=2? Colors.green: Colors.grey,
                        width: 2
                      )
                    ),
                    child: CircleAvatar(
                      backgroundImage: AssetImage('assets/images/image 2.png'),
                      
                    ),
                  ),
                );
              })),
          Expanded(
            flex: 4,
            child: ListView.builder(
              itemCount: 20,
              scrollDirection: Axis.vertical,
              itemBuilder: (context, index){
                return ListTile(
                  leading: CircleAvatar(),
                  title: Text('user $index'),
                  subtitle: Text('hello'),
                  trailing: Icon(Icons.call),
                );
              }))
        ],
      ),
    );
  }
}