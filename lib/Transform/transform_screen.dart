
import 'package:flutter/material.dart';

class TransformScreen extends StatelessWidget {
  const TransformScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue.shade300,
        centerTitle: true,
        title: Text('Tranform Container'),
      ),
      body: Stack(
        children: [
          Align(
            alignment: Alignment.center,
            child: Transform.rotate(
              angle: -0.2,
              child: Container(
                padding: EdgeInsets.all(16),
                height: 180,
                width: 300,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: LinearGradient(
                    colors: [Colors.deepPurple, Colors.orangeAccent],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight
                    )
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('thinkmoney', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),),
                        Text('credit card', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Icon(Icons.view_compact, color: Colors.white,size: 32,),
                        Icon(Icons.wifi,  color: Colors.white,),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 5.0, top: 1),
                      child: Text('5185  8100  0000  0000', style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold),),
                    ),
                    SizedBox(height: 8,),
                    Padding(
                      padding: const EdgeInsets.only(left:8.0),
                      child: Row(
                        children: [
                          Column(
                            children: [
                              Text('VALID FROM', style: TextStyle(fontSize: 6, color: Colors.white, fontWeight: FontWeight.bold),),
                              Text('03/22', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),),
                            ],
                          ),
                          SizedBox(width: 20,),
                          Column(
                            children: [
                              Text('EXPIRE END', style: TextStyle(fontSize: 6, color: Colors.white, fontWeight: FontWeight.bold),),
                              Text('10/26', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        SizedBox(
                          height: 20,
                          width: 50,
                          child: Image.asset('assets/images/cardlogo.png'),
                        )
                        
                      ],
                    ),
                    
                  ],
                ),
              ),
              ),
          ),
        ],
      )
    );
  }
}