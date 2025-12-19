import 'package:flutter/material.dart';

class AlertDialogueScreen extends StatelessWidget {
  const AlertDialogueScreen({super.key});

  @override
  Widget build(BuildContext context) {
    void showAlert() {}
    return Scaffold(
      appBar: AppBar(
        title: Text('Alert dailogue'),
        centerTitle: true,
        backgroundColor: Colors.orange,
      ),
      body: Center(
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.black,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          onPressed: () {
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return AlertDialog(
                  title: Text("Delete Item"),
                  content: Text("Are you sure you want to delete this item?"),
                  actions: [
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pop(); // close dialog
                      },
                      child: Text("Cancel"),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      child: Text("Delete"),
                    ),
                  ],
                );
              },
            );
          },
          child: Text(
            'Show Alert dailogue',
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
    );
  }
}
