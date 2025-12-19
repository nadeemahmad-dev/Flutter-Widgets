import 'package:flutter/material.dart';

class RowWithColumScreen extends StatelessWidget {
  const RowWithColumScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Row With Coloum'),
        centerTitle: true,
        backgroundColor: Colors.pink,
      ),
      body: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Container(
                height: 100,
                width: 100,
                alignment: Alignment.center,
                color: Colors.amber,
                child: Text('Coloum 1'),
              ),
              Container(
                width: 100,
                height: 100,
                alignment: Alignment.center,
                color: Colors.purple,
                child: Text('Coloum 2'),
              ),
              Container(
                width: 100,
                height: 100,
                alignment: Alignment.center,
                color: Colors.green,
                child: Text('Coloum 3'),
              ),
            ],
          )
        ],
      ),
    );
  }
}