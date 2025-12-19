import 'package:flutter/material.dart';

class AnimatedCrossFadeScreen extends StatefulWidget {
  const AnimatedCrossFadeScreen({super.key});

  @override
  State<AnimatedCrossFadeScreen> createState() => _AnimatedCrossFadeScreenState();
}

class _AnimatedCrossFadeScreenState extends State<AnimatedCrossFadeScreen> {
   bool _showFirst = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Animated CrossFade Screen'),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          children: [
            AnimatedCrossFade(
              firstChild: Container(
                    width: 150,
                    height: 150,
                    color: Colors.red,
                    child: Center(child: Text("First")),
                  ), 
              secondChild: Container(
                width: 150,
                height: 150,
                color: Colors.green,
                child: Center(child: Text("Second")),
              ), 
              crossFadeState:_showFirst ? CrossFadeState.showFirst: CrossFadeState.showSecond , 
              duration: Duration(seconds: 1)),
              ElevatedButton(onPressed:(){
                setState(() {
                  _showFirst=!_showFirst;
                });
              }, child: _showFirst? Text('Show Second'): Text('Show First'))
          ],
        ),
      ),
    );
  }
}