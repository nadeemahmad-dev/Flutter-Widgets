import 'package:flutter/material.dart';

class ButtonsScreen extends StatefulWidget {
  const ButtonsScreen({super.key});

  @override
  State<ButtonsScreen> createState() => _ButtonsScreenState();
}

class _ButtonsScreenState extends State<ButtonsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Buttons Screen'),
        backgroundColor: Colors.blue,
        centerTitle: true
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.amber,
        onPressed: (){}, child: Icon(Icons.download),),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusDirectional.circular(10)
                  )
                ),
                onPressed: (){}, child: Text('Elevated Button')),
              IconButton(onPressed: (){}, icon: Icon(Icons.add)),
              TextButton(onPressed: (){}, child: Text('Text Button')),
            ],
          ),
          Row(
            children: [
              OutlinedButton(
                style: ButtonStyle(backgroundColor: WidgetStateProperty.all(Colors.amber)),
                onPressed: (){}, child: Text('Outlined Button'))
            ],
          ),
        ],
      ),
    );
  }
}