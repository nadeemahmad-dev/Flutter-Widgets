import 'package:flutter/material.dart';

class FruitDroppingGameScreen extends StatefulWidget {
  const FruitDroppingGameScreen({super.key});

  @override
  State<FruitDroppingGameScreen> createState() => _FruitDroppingGameScreenState();
}

class _FruitDroppingGameScreenState extends State<FruitDroppingGameScreen> {
  Color caughtColor= Colors.grey;
  int apple_score=0;
    int banana_score=0;
    int grapes_score=0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Mini Fruit Drop Game'),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body:Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Draggable(
                data: 'Banana',
                feedback: fruitEmoji('🍌'),
                child: fruitEmoji('🍌'),
                childWhenDragging: fruitEmoji('🍌', faded: true),
              ),
              Draggable(
                data: 'Apple',
                feedback: fruitEmoji('🍎'),
                child: fruitEmoji('🍎'),
                childWhenDragging: fruitEmoji('🍎', faded: true),
              ),
              Draggable(
                data: 'Grapes',
                feedback: fruitEmoji('🍇'),
                child: fruitEmoji('🍇'),
                childWhenDragging: fruitEmoji('🍇', faded: true),
              ),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: DragTarget(
                  onAccept: (data){
                    if(data=='Apple'){
                     setState(() {
                      apple_score+=1;
                      print(apple_score);
                    });
                    }
                    else{
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Invalid Basket'))
                      );
                    }
                    
                  },
                  onWillAccept: (color) => true,
                  builder: (context, candidatedata, rejectdata){
                    return Container(
                      margin: EdgeInsets.all(20),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: candidatedata.isEmpty? caughtColor: Colors.black,
                      ),
                      height: 100,
                       child: Text('Apple Score : $apple_score', textAlign: TextAlign.center,style: TextStyle(fontWeight: FontWeight.bold),),
                    );
                  }),
              ),
              Expanded(
                child: DragTarget(
                  onAccept: (data){
                    if(data=='Banana'){
                     setState(() {
                      banana_score+=1;
                    });
                    }
                    else{
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Invalid Basket'))
                      );
                    }
                    
                  },
                  onWillAccept: (color) => true,
                  builder: (context, candidatedata, rejectdata){
                    return Container(
                      margin: EdgeInsets.all(20),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: candidatedata.isEmpty? caughtColor: Colors.black,
                      ),
                      height: 100,
                       child: Text('Banana Score : $banana_score', textAlign: TextAlign.center,style: TextStyle(fontWeight: FontWeight.bold),),
                    );
                  }),
              ),
              Expanded(
                child: DragTarget(
                  onAccept: (data){
                    if(data=='Grapes'){
                     setState(() {
                      grapes_score+=1;
                    });
                    }
                    else{
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Invalid Basket'))
                      );
                    }
                    
                  },
                  onWillAccept: (color) => true,
                  builder: (context, candidatedata, rejectdata){
                    return Container(
                      margin: EdgeInsets.all(20),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: candidatedata.isEmpty? caughtColor: Colors.black,
                      ),
                       height: 100,
                       child: Text(textAlign: TextAlign.center, 'Grapes \nScore : $grapes_score', style:TextStyle(fontWeight: FontWeight.bold) ,),
                    );
                  }),
              ),
            ],
          )
        ],
      ) ,
    );
  }
  Widget fruitEmoji(String emoji, {bool faded = false}) {
    return Opacity(
      opacity: faded ? 0.3 : 1,
      child: Text(
        emoji,
        style: TextStyle(fontSize: 50),
      ),
    );
  }
}