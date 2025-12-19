import 'package:flutter/material.dart';

class ToolTipScreen extends StatefulWidget {
  const ToolTipScreen({super.key});

  @override
  State<ToolTipScreen> createState() => _ToolTipScreenState();
}

class _ToolTipScreenState extends State<ToolTipScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tool Tip'),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      body: Center(
        child: Tooltip(
          message: 'This is Refresh Icon',
          child: Icon(Icons.refresh),
        ),
      ),
    );
  }
}