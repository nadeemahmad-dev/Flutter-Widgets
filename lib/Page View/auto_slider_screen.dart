import 'package:flutter/material.dart';

class AutoSliderScreen extends StatefulWidget {
  const AutoSliderScreen({super.key});

  @override
  State<AutoSliderScreen> createState() => _AutoSliderScreenState();
}

class _AutoSliderScreenState extends State<AutoSliderScreen> {
  final List<String> networkImages = [
  "https://picsum.photos/id/237/200/200",
  "https://picsum.photos/id/238/200/200",
  "https://picsum.photos/id/239/200/200",
  "https://picsum.photos/id/240/200/200",
  "https://picsum.photos/id/241/200/200",
  "https://picsum.photos/id/242/200/200",
];

  PageController _controller= PageController();
  int _currentPage=0;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.delayed(Duration(seconds: 5), autoSlide);
  }
   void autoSlide() {
    if (_controller.hasClients) {
      _currentPage+=1;
      _controller.animateToPage(
      _currentPage % 6, 
      duration: Duration(milliseconds: 500),
      curve: Curves.easeInOut,
      );
      Future.delayed(Duration(seconds: 2), autoSlide);
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Image Slider'),
        centerTitle: true,
        backgroundColor: Colors.deepOrange,
      ),
      body: Column(
        children: [
          Expanded(
            child: PageView(
              controller: _controller,
              children: List.generate(6, (index){
                return Image.network(networkImages[index], fit: BoxFit.fill,);
              }),
            )),
            SizedBox(height: 30,),
            
        ],
      ),
    );
  }
}