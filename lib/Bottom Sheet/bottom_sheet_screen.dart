import 'package:flutter/material.dart';

class BottomSheetScreen extends StatefulWidget {
  const BottomSheetScreen({super.key});

  @override
  State<BottomSheetScreen> createState() => _BottomSheetScreenState();
}

class _BottomSheetScreenState extends State<BottomSheetScreen> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar:  AppBar(
        title: Text('Bottom Sheet'),
        centerTitle: true,
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: (){
            showModalBottomSheet(
              backgroundColor: Colors.amber,
              barrierLabel: 'Bottom Sheet',
              context: context, builder: (context){
              return Container(
                padding: EdgeInsets.all(10),
                height: 150,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      flex: 2,
                      child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6)
                        ),
                        backgroundColor: Colors.black
                      ),
                      onPressed: (){}, 
                      child: Text('Login', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),))),
                    Flexible(
                      flex: 1,
                      child: Container()),
                    Expanded(
                      flex: 2,
                      child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6)
                        ),
                        backgroundColor: Colors.white
                      ),
                      onPressed: (){}, 
                      child: Text('Sign Up', style: TextStyle(color: Colors.black),))),
                  ],
                ),
              );
            });
          },
          child: Text('Show Bottom Sheet'),
      ),
    ));
  }
}