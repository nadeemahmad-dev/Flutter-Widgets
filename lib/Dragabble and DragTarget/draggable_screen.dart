import 'package:flutter/material.dart';

class DraggableScreen extends StatefulWidget {
  const DraggableScreen({super.key});

  @override
  State<DraggableScreen> createState() => _DraggleScreenState();
}

class _DraggleScreenState extends State<DraggableScreen> {
  Color caughtColor = Colors.grey;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Draggable Screen'),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          children: [
            Row(
              children: [
               Draggable<Color>(
                data: Colors.red,
                feedback: CircleAvatar(backgroundColor: Colors.red, radius: 30),
                childWhenDragging: CircleAvatar(backgroundColor: Colors.red.withOpacity(0.3), radius: 30),
                child: CircleAvatar(backgroundColor: Colors.red, radius: 30),
              ),
                Draggable(
                  data: Colors.amber,
                  feedback: CircleAvatar(radius: 30,backgroundColor: Colors.amber,),
                  childWhenDragging: CircleAvatar(radius: 30,backgroundColor: Colors.amber.withOpacity(0.3),),
                  child: CircleAvatar(radius: 30, backgroundColor: Colors.amber,) ),
                Draggable(
                  data: Colors.blue,
                  feedback: CircleAvatar(radius: 30,backgroundColor: Colors.green,),
                  childWhenDragging: CircleAvatar(radius: 30,backgroundColor: Colors.green.withOpacity(0.3),),
                  child: CircleAvatar(radius: 30, backgroundColor: Colors.green,) ),
              ],
            ),
            SizedBox(height: 20,),
            DragTarget<Color>(
              onAccept: (color) {
              setState(() {
                caughtColor = color;
              });
            },
            onWillAccept: (color) => true,
              builder: (context, candidatedata, rejectdata){
                return Container(
                  height: 150,
                  width: 150,
                  color: candidatedata.isEmpty ? caughtColor: Colors.black,
                  alignment: Alignment.center,
                  child: Text('Drop here'),
                );
              })
          ],
        ),
      ),
    );
  }
}