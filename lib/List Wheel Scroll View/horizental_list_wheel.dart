import 'package:flutter/material.dart';

class HorizentalListWheelScreen extends StatefulWidget {
  const HorizentalListWheelScreen({super.key});

  @override
  State<HorizentalListWheelScreen> createState() => _NumberPickerScreenState();
}

class _NumberPickerScreenState extends State<HorizentalListWheelScreen> {
    final FixedExtentScrollController controller =
      FixedExtentScrollController(initialItem: 5);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Number Picker")),
      body: RotatedBox(
  quarterTurns: -1,
  child: ListWheelScrollView(
    itemExtent: 300,
    children: [
      for (int i = 1; i <= 10; i++)
        RotatedBox(
          quarterTurns: 1,
          child: Container(
            color: Colors.primaries[i % Colors.primaries.length],
            child: Center(child: Text("Item $i")),
          ),
        )
    ],
  ),
)

    );
  }
}