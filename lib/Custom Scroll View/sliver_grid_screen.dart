import 'package:flutter/material.dart';

class SilverGridScreen extends StatelessWidget {
  const SilverGridScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: Colors.red,
            expandedHeight: 150,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(title: Text('Flexiable appbar')),
            actions: [
              PopupMenuButton(
                itemBuilder: (BuildContext context) {
                  return [PopupMenuItem(child: Text('New Chat'))];
                },
              ),
              Icon(Icons.camera_alt),
            ],
          ),
          SliverGrid(
            delegate: SliverChildBuilderDelegate((context, index) {
              return Container(
                decoration: BoxDecoration(
                  color: Colors.green[100 * (index % 10)],
                ),
                child: Center(child: Text("Grid $index")),
              );
            }, childCount: 15),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
            ),
          ),
        ],
      ),
    );
  }
}
