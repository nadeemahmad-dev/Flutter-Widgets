import 'package:flutter/material.dart';

class FlixableScreen extends StatelessWidget {
  const FlixableScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar:AppBar(
        backgroundColor: Colors.blue,
        title: Text('Flex'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Flexible(
            flex: 1,
            child: Row(
              children: [
                Flexible(
                  flex: 2,
                  child: Container(
                    color: Colors.green,
                  )),
                Flexible(
                  flex: 3,
                  child: Container(
                    color: Colors.amber,
                   
                  )),
              ],
            ),
          ),
          Flexible(
            flex: 2,
            child: Container(
           color: Colors.red,
          )),
          Flexible(
            flex: 1,
            child: Container(
           color: Colors.green,
          )),
        ],
      ),

    );
  }
}