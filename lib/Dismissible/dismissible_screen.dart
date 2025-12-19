import 'package:flutter/material.dart';

class DismissibleScreen extends StatefulWidget {
  const DismissibleScreen({super.key});

  @override
  State<DismissibleScreen> createState() => _DismissibleScreenState();
}

class _DismissibleScreenState extends State<DismissibleScreen> {
  List<String> items = List.generate(10, (i) => "Item ${i + 1}");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Dismissible Example")),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];

          return Dismissible(
            key: Key(item),
            direction: DismissDirection.horizontal,
            background: Container(
              color: Colors.green,
              alignment: Alignment.centerLeft,
              padding: EdgeInsets.only(left: 20),
              child: Icon(Icons.archive, color: Colors.white),
            ),
            secondaryBackground: Container(
              color: Colors.red,
              alignment: Alignment.centerRight,
              padding: EdgeInsets.only(right: 20),
              child: Icon(Icons.delete, color: Colors.white),
            ),
            confirmDismiss: (direction) async {
              if (direction == DismissDirection.startToEnd) {
                return await showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: Text("Confirm"),
                    content: Text("Do you want to Archieve $item?"),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context, false),
                        child: Text("Cancel"),
                      ),
                      TextButton(
                        onPressed: () => Navigator.pop(context, true),
                        child: Text("Yes"),
                      ),
                    ],
                  ),
                );
              } else {
                return await showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: Text("Confirm"),
                    content: Text("Do you really want to remove $item?"),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context, false),
                        child: Text("Cancel"),
                      ),
                      TextButton(
                        onPressed: () => Navigator.pop(context, true),
                        child: Text("Yes"),
                      ),
                    ],
                  ),
                );
              }
            },
            onDismissed: (direction) {
              if(direction==DismissDirection.startToEnd){
                 ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text("$item Archived")));
              }
              else{
              setState(() {
                items.removeAt(index);
              });

              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text("$item dismissed")));
            }},
            child: Card(child: ListTile(title: Text(item))),
          );
        },
      ),
    );
  }
}
