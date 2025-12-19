import 'package:flutter/material.dart';

class CustomScrollViewScreen extends StatelessWidget {
  const CustomScrollViewScreen({super.key});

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
          SliverToBoxAdapter(
            child: Center(child: Text('Here is Silver List ', style: TextStyle(fontWeight: FontWeight.bold),)),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) => ListTile(title: Text('Person $index')),
              childCount: 10,
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Center(child: Text('Here is Silver Grid ', style: TextStyle(fontWeight: FontWeight.bold),)),
            ),
          ),
          SliverGrid(
            delegate: SliverChildBuilderDelegate(
              (context, index) => Container(
                color: Colors.teal[100 * (index % 9)],
                child: Center(child: Text("Grid $index")),
              ),
              childCount: 12,
            ),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
            ),
          ),
          SliverFillRemaining(
            hasScrollBody: false,
            child: Center(child: Text("This takes all remaining space")),
          ),
          
        ],
      ),
    );
  }
}
