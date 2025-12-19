import 'dart:async';

import 'package:flutter/material.dart';

class SliderScreen extends StatefulWidget {
  const SliderScreen({super.key});

  @override
  State<SliderScreen> createState() => _SliderScreenState();
}

class _SliderScreenState extends State<SliderScreen> {
  double _currentSliderValue = 20;
  double _currentSliderValue1 = 0;
  bool isPlay=false;
  Timer? _timer;
  startSlider(){
    _timer=Timer.periodic(Duration(seconds: 1), (timer){
     setState(() {
       if(_currentSliderValue1<100 && isPlay==true){
        _currentSliderValue1+=1;
       }
       else{
        _timer!.cancel();
        isPlay=false;
        if(_currentSliderValue1==100){
          _currentSliderValue1=0;
        }
        
       }
     });
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: Text('Slider'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Slider(
              value: _currentSliderValue,
              min: 0,
              max: 100,
              divisions: 5,
              label: '$_currentSliderValue',
              onChanged: (value) {
                setState(() {
                  _currentSliderValue=value;
                });
              },
            ),
            SizedBox(height: 20,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('$_currentSliderValue1'),
                  IconButton(onPressed: (){
                    setState(() {
                      isPlay=!isPlay;
                      startSlider();
                    });
                  }, icon: isPlay? Icon(Icons.pause):Icon(Icons.play_arrow)),
                  Text('100'),
                ],),
            ),
            Slider.adaptive(
              value:_currentSliderValue1,
              max: 100,
              min: 0,
              divisions: 100,
              thumbColor: Colors.black,
              activeColor: Colors.black,
              label: '$_currentSliderValue1',
              onChanged: (value) {
                setState(() {
                  _currentSliderValue1=value;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}