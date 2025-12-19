import 'package:flutter/material.dart';

class ContainersScreen extends StatelessWidget {
  const ContainersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Containers'),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: double.infinity,
            margin: EdgeInsets.only(top: 20),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.amber,
                width: 5
              )
              
            ),
            child: Text('N', style: TextStyle(fontSize: 50),),
            ),
            SizedBox(height: 20,),
            Container(
              height: 200,
              width: 300,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.rectangle,
                gradient: LinearGradient(
                  colors: [Colors.black, Colors.blue, Colors.amber],
                        begin: Alignment.bottomRight,
                        end: Alignment.topLeft,
                      ),
                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(35), bottomRight: Radius.elliptical(20, 35)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.orange,
                    blurRadius: 10,
                    offset: Offset(10, 10)
                    )
                  ]
                ),
                child: Text('Linera Gradient '),
                  )
          
        ],
      ),
    );
  }
}