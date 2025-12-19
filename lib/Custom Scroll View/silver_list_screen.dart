import 'package:flutter/material.dart';

class SilverListScreen extends StatelessWidget {
  const SilverListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: Colors.red,
            expandedHeight: 150,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text('Flexiable appbar'),
            ),
            actions: [
              PopupMenuButton(itemBuilder: (BuildContext context){
                return [
                 PopupMenuItem(child: Text('New Chat'))
                ];
              }),
              Icon(Icons.camera_alt)
            ],
          
          ),
          SliverList(delegate: SliverChildBuilderDelegate(
            (context, index) => ListTile(
              title: Text('Person $index'),
            ),
            childCount: 20
          ), )
        ],
      ),
    );
  }
}
