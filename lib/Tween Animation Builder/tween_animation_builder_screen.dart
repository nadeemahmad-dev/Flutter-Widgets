import 'package:flutter/material.dart';

class TweenAnimationBuilderScreen extends StatefulWidget {
  const TweenAnimationBuilderScreen({super.key});

  @override
  State<TweenAnimationBuilderScreen> createState() => _TweenAnimationBuilderScreenState();
}

class _TweenAnimationBuilderScreenState extends State<TweenAnimationBuilderScreen> {
  double _targetsize=100;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        TweenAnimationBuilder(
          tween: Tween<double>(begin: 50, end:_targetsize ), 
          duration: Duration(seconds: 1), 
          builder: (context,value, child){
            return Container(
              width: value,
              height: value,
              color: Colors.blue
            );
          }),
          ElevatedButton(onPressed: (){
            setState(() {
              _targetsize= _targetsize==100? 200:100;
            });
          }, child: Text('Tween'))
      ],
    );
  }
}