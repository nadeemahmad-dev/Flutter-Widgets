import 'package:flutter/material.dart';

class StepperScreen extends StatefulWidget {
  const StepperScreen({super.key});

  @override
  State<StepperScreen> createState() => _StepperScreenState();
}

class _StepperScreenState extends State<StepperScreen> {
  int _currentstep=0;
  bool _vertical=true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Stepper Form'),
        centerTitle: true,
        backgroundColor: Colors.blue,),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AnimatedSwitcher(duration: Duration(milliseconds: 300), 
            transitionBuilder: (child, animation) =>
                  ScaleTransition(scale: animation, child: child),
            child: SwitchListTile(
            key: ValueKey(_vertical),
            activeColor: Colors.blue,
            dense: true,
            visualDensity: VisualDensity(horizontal: -4, vertical: -4 , ),
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            value: _vertical, 
            title: Text('Verticall Stepper?', style: TextStyle(fontWeight: FontWeight.bold),),
            subtitle: Text('Vertical/Horizontal direction '),
            onChanged: (val){
            setState(() {
              _vertical=!_vertical;
            });
            }),),
            Expanded(
              child: Stepper(
                type: _vertical? StepperType.vertical : StepperType.horizontal,
                connectorColor: MaterialStateProperty.all(Colors.blue),
                
                currentStep: _currentstep,
                stepIconHeight: 35,
                stepIconWidth: 35,
                stepIconMargin: EdgeInsets.all(4),
                onStepCancel: (){
                  if(_currentstep>0){
                    setState(() {
                      _currentstep--;
                    });
                  }
                },
                onStepContinue: (){
                  if(_currentstep<2){
                  setState(() {
                    _currentstep++;
                  });
                  }
                 
                },
                onStepTapped: (value) {
                  setState(() {
                    _currentstep=value;
                  });
                },

                stepIconBuilder: (stepIndex, stepState) {
                  if(stepIndex==_currentstep){
                    return Icon(Icons.check, color: Colors.white,);
                  }
                  else if(stepIndex==0){
                    return Text('1',style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),);
                  }
                  else if(stepIndex==1){
                    return Text('2',style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),);
                  }
                  else if(stepIndex==2){
                    return Text('3',style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),);
                  }
                },
                steps: [
                  Step(
                    stepStyle: StepStyle(
                      border: Border.all(color: Colors.white),
                      color: Colors.blue),
                    title: Text("Name"), content: Column(
                    children: [
                      TextFormField(
                        decoration: InputDecoration(
                          label: Text('Your Name')
                        ),
                      ),
                    ],
                  )),
                  Step(
                    isActive: _currentstep >= 0,
                    state: _currentstep > 0 ? StepState.complete : StepState.indexed,
                    stepStyle: StepStyle(
                      border: Border.all(color: Colors.white),
                      ),
                    title: Text("Phone"), content: Column(
                    children: [
                      TextFormField(
                        decoration: InputDecoration(
                          label: Text('Your Phone')
                        ),
                      )
                    ],
                  )),
                  Step(
                    stepStyle: StepStyle(
                      border: Border.all(color: Colors.white),
                      color: Colors.blue),
                    title: Text("Adress"), content: Column(
                    children: [
                      TextFormField(
                        decoration: InputDecoration(
                          label: Text('Your Address')
                        ),
                      ),
                    ],
                  ))
                ]),
            ),
          ],
        ),
    );
  }
}