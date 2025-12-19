import 'package:flutter/material.dart';

class NumberPickerScreen extends StatefulWidget {
  const NumberPickerScreen({super.key});

  @override
  State<NumberPickerScreen> createState() => _NumberPickerScreenState();
}

class _NumberPickerScreenState extends State<NumberPickerScreen> {
    final FixedExtentScrollController controller =
      FixedExtentScrollController(initialItem: 5);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Number Picker")),
      body: Center(
        child: ListWheelScrollView.useDelegate(
          controller: controller,
          itemExtent: 50,
          diameterRatio: 1.2,
          perspective: 0.004,
          physics: FixedExtentScrollPhysics(),
          useMagnifier: true,
          magnification: 1.3,
          onSelectedItemChanged: (index) {
            print("Selected: $index");
          },
          childDelegate: ListWheelChildBuilderDelegate(
            builder: (context, index) {
              if (index < 1 || index > 30) return null;
              return Container(
                alignment: Alignment.center,
                child: Text(
                  "$index",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}