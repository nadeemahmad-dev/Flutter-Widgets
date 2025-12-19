import 'dart:async';

import 'package:flutter/material.dart';

class ProgressIndicatorScreen extends StatefulWidget {
  const ProgressIndicatorScreen({super.key});

  @override
  State<ProgressIndicatorScreen> createState() => _ProgressIndicatorScreenState();
}

class _ProgressIndicatorScreenState extends State<ProgressIndicatorScreen> {
  double progress=0.0;
  bool downloading=false;
  Timer? _timer;
  void startDownloading(){
    if(downloading){return; }
    if(progress>=1.0){
      setState(() {
        progress=0.0;
      });
      
    }
    downloading=true;
    _timer=Timer.periodic(Duration(seconds: 1), (timer){
      setState(() {
        progress+=0.01;
      });
      if(progress>=1.0){
        _timer?.cancel();
        downloading=false;
      }
    });
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _timer?.cancel();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Progress Indicator",
          style: TextStyle(
              color: Colors.white, fontSize: 25, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.lightBlueAccent,
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: startDownloading,
        backgroundColor: Colors.blue,
        child: Icon(
          Icons.download,
          color: Colors.white,
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Circular Progress Indicator",
              style: TextStyle(fontSize: 25),
            ),
            SizedBox(height: 20),
            CircularProgressIndicator(
              value: progress,
              color: Colors.amber,
              backgroundColor: Colors.black,
            ),
            SizedBox(height: 20),
            Text(
              "${(progress * 100).toStringAsFixed(1)}%", // Display percentage
              style: TextStyle(fontSize: 20),
            ),
            SizedBox(height: 40),
            Text(
              "Linear Progress Indicator",
              style: TextStyle(fontSize: 25),
            ),
            SizedBox(height: 20),
            LinearProgressIndicator(
              value: progress,
              minHeight: 5,
              backgroundColor: Colors.black,
              color: Colors.blue,
            ),
            SizedBox(height: 20),
            Text(
              "${(progress * 100).toStringAsFixed(1)}%", // Display percentage
              style: TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}