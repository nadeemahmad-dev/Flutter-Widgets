import 'package:flutter/material.dart';

class DotInidcatorScreen extends StatefulWidget {
  const DotInidcatorScreen({super.key});

  @override
  State<DotInidcatorScreen> createState() => _DotInidcatorScreenState();
}

class _DotInidcatorScreenState extends State<DotInidcatorScreen> {
  PageController _controller=PageController();
  int _currentPage=0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('On-Boarding Screen'),
        backgroundColor: Colors.pink,
      ),
      body: Column(
        children: [
          Expanded(
            child: PageView(
              controller: _controller,
              onPageChanged: (index){
                setState(() {
                  _currentPage=index;
                });
                
              },
              children: [
                Container(color: Colors.blue, alignment: Alignment.center, child: Text('Welcome', style: TextStyle(fontWeight: FontWeight.bold),),),
                Container(color: Colors.blue, alignment: Alignment.center, child: Text('Learn', style: TextStyle(fontWeight: FontWeight.bold),),),
                Container(color: Colors.blue,alignment: Alignment.center, child: Text('Start', style: TextStyle(fontWeight: FontWeight.bold),),),
              ],
            )),
            SizedBox(height: 20,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(3, (index){
                return AnimatedContainer(duration: Duration(
                  microseconds: 300,
                ),
                width: _currentPage==index? 16:8,
                margin: EdgeInsets.all(8),
                height: 8,
                decoration: BoxDecoration(
                  color: _currentPage==index? Colors.black : Colors.grey,
                  borderRadius: BorderRadius.circular(5)
                ),
                );
              }),
            )
        ],

      ),
    );
  }
  
}