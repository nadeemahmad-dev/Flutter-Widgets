import 'package:flutter/material.dart';

class LongPressReorderDemo extends StatefulWidget {
  @override
  _LongPressReorderDemoState createState() => _LongPressReorderDemoState();
}

class _LongPressReorderDemoState extends State<LongPressReorderDemo> {
  List<String> items = [
    "🍎 Apple",
    "🍌 Banana",
    "🍊 Orange",
    "🍇 Grapes",
    "🥭 Mango",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("LongPressDraggable Reorder List")),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          return buildDraggableItem(index);
        },
      ),
    );
  }

  Widget buildDraggableItem(int index) {
    final item = items[index];

    return LongPressDraggable<String>(
      data: item,
      feedback: buildCard(item, Colors.grey.shade300), // shown while dragging
      childWhenDragging: buildCard(item, Colors.grey.shade300), // placeholder
      child: DragTarget<String>(
        onWillAccept: (incoming) => incoming != item,
        onAccept: (incoming) {
          setState(() {
            final oldIndex = items.indexOf(incoming!);
            items.removeAt(oldIndex);
            items.insert(index, incoming);
          });
        },
        builder: (context, candidateData, rejectedData) {
          return buildCard(item, Colors.white);
        },
      ),
    );
  }

  Widget buildCard(String text, Color color) {
    return Card(
      elevation: 2,
      margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Container(
        height: 60,
        alignment: Alignment.centerLeft,
        padding: EdgeInsets.symmetric(horizontal: 16),
        color: color,
        child: Text(text, style: TextStyle(fontSize: 18)),
      ),
    );
  }
}
