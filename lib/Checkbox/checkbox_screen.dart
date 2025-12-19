import 'package:flutter/material.dart';

class CheckboxScreen extends StatefulWidget {
  const CheckboxScreen({super.key});

  @override
  State<CheckboxScreen> createState() => _CheckboxScreenState();
}

class _CheckboxScreenState extends State<CheckboxScreen> {
  bool isChecked = false;
  List<String> data = ['Flutter', 'React', 'Vue', 'Angular'];
  String selected_value="Flutter";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: Text('Checkbox'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text( 'Are you agree ?'),
                Checkbox(
                  value: isChecked,
                  activeColor: Colors.black,
            
                  onChanged: (value) {
                    setState(() {
                      isChecked =!isChecked;
                      print(isChecked);
                    });
                  },
                ),
            
              ],
            ),
            Text('Select your favorite framework'),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Flutter'),
                Radio(value: "Flutter",groupValue: selected_value,onChanged: (value) {
                  setState(() {
                    selected_value=value!;
                    print(value);
                  });
                },),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('React'),
                Radio(value: "React",groupValue: selected_value,onChanged: (value) {
                  setState(() {
                    selected_value=value!;
                    print(value);
                  });
                },),
              ],
            ),
          ],
        ),
      ),
    );
  }
}