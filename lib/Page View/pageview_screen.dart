import 'package:flutter/material.dart';

class PageViewScreen extends StatefulWidget {
  const PageViewScreen({super.key});

  @override
  State<PageViewScreen> createState() => _PageViewScreenState();
}

class _PageViewScreenState extends State<PageViewScreen> {
  PageController _controller=PageController( initialPage: 1);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Page View Screen'),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: PageView(
        controller: _controller,

        onPageChanged: (index){
          print(index);
        },
        children: [
          Text('Page One'),
          Text('Page two'),
          Text('Page three'),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.arrow_forward),
        onPressed: (){
        _controller.nextPage(duration: Duration(microseconds: 300), curve: Curves.easeInBack);
      }),
    );
  }
}