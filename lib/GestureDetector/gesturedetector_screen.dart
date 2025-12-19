import 'package:flutter/material.dart';

class SwipeCardsDemo extends StatefulWidget {
  const SwipeCardsDemo({super.key});

  @override
  _SwipeCardsDemoState createState() => _SwipeCardsDemoState();
}

class _SwipeCardsDemoState extends State<SwipeCardsDemo> {
  List<String> cards = List.generate(10, (index) => "Card ${index + 1}");
  double x = 0;
  double y = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: Center(
        child: Stack(
          alignment: Alignment.center,
          children: cards.asMap().entries.map((entry) {
            int index = entry.key;
            String card = entry.value;
            if (index == 0) {
              return GestureDetector(
                onPanUpdate: (details) {
                  setState(() {
                    x += details.delta.dx;
                    y += details.delta.dy;
                  });
                },
                onPanEnd: (details) {
                  if (x.abs() > 100 || y.abs() > 100) {
                    // Remove top card on swipe
                    setState(() {
                      cards.removeAt(0);
                      x = 0;
                      y = 0;
                    });
                  } else {
                    // Reset back
                    setState(() {
                      x = 0;
                      y = 0;
                    });
                  }
                },
                child: Transform.translate(
                  offset: Offset(x, y),
                  child: buildCard(card, Colors.blue),
                ),
              );
            } else {
              // Background cards
              return buildCard(card, Colors.grey);
            }
          }).toList().reversed.toList(), // reverse to keep last card at bottom
        ),
      ),
    );
  }

  Widget buildCard(String text, Color color) {
    return Container(
      width: 300,
      height: 400,
      margin: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black26, blurRadius: 10, spreadRadius: 2),
        ],
      ),
      child: Center(
        child: Text(
          text,
          style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
