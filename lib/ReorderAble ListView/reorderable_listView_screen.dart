import 'package:flutter/material.dart';

class ReorderAbleListViewScreen extends StatefulWidget {
  const ReorderAbleListViewScreen({super.key});

  @override
  State<ReorderAbleListViewScreen> createState() => _ReorderAbleListViewState();
}

class _ReorderAbleListViewState extends State<ReorderAbleListViewScreen> {
  List<String> items = ["Apple", "Banana", "Orange", "Mango"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Recordable ListView'),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
     body: ReorderableListView(
  children: [
    for (final item in items)
      ListTile(
        key: ValueKey(item),
        title: Text(item),
      )
  ],
  onReorder: (oldIndex, newIndex) {
    setState(() {
      if (newIndex > oldIndex) newIndex--;
      final element = items.removeAt(oldIndex);
      items.insert(newIndex, element);
    });
  },
  proxyDecorator: (child, index, animation) {
    return Material(
      elevation: 8,
      color: Colors.transparent,
      child: child,
    );
  },
)

    );
  }
}