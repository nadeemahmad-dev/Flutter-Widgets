import 'package:flutter/material.dart';

class DismissibleSliverScreen extends StatefulWidget {
  @override
  _DismissibleSliverExampleState createState() => _DismissibleSliverExampleState();
}

class _DismissibleSliverExampleState extends State<DismissibleSliverScreen> {
  List<String> items = List.generate(15, (i) => "Sliver Item ${i + 1}");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Dismissible + SliverList")),
      body: CustomScrollView(
        slivers: [
          // SliverAppBar
          SliverAppBar(
            floating: true,
            expandedHeight: 100,
            flexibleSpace: FlexibleSpaceBar(title: Text("Swipe to dismiss")),
          ),

          // SliverList with Dismissible
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final item = items[index];

                return Dismissible(
                  key: Key(item),
                  direction: DismissDirection.endToStart, // only right to left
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

                  // 🔹 confirm before delete
                  confirmDismiss: (direction) async {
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
                  },

                  // 🔹 remove item after dismiss
                  onDismissed: (direction) {
                    setState(() {
                      items.removeAt(index);
                    });

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("$item dismissed")),
                    );
                  },

                  child: Card(
                    margin: EdgeInsets.symmetric(vertical: 4, horizontal: 12),
                    child: ListTile(
                      title: Text(item),
                      leading: Icon(Icons.list),
                    ),
                  ),
                );
              },
              childCount: items.length,
            ),
          ),
        ],
      ),
    );
  }
}
