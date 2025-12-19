import 'dart:ui';
import 'package:flutter/material.dart';

class AnimatedGlassyCard extends StatefulWidget {
  @override
  _AnimatedGlassyCardState createState() => _AnimatedGlassyCardState();
}

class _AnimatedGlassyCardState extends State<AnimatedGlassyCard> {
  bool _visible = false;

  @override
  void initState() {
    super.initState();
    // Trigger animation after screen builds
    Future.delayed(Duration(milliseconds: 300), () {
      setState(() {
        _visible = true;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background Image
          Image.network(
            "https://images.unsplash.com/photo-1587473555771-96aef0d968cc?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
            fit: BoxFit.cover,
          ),

          // Center Animated Glass Card
          Center(
            child: AnimatedSlide(
              offset: _visible ? Offset(0, 0) : Offset(0, 1), // from bottom
              duration: Duration(milliseconds: 600),
              curve: Curves.easeOutCubic,
              child: AnimatedOpacity(
                opacity: _visible ? 1 : 0,
                duration: Duration(milliseconds: 800),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(25),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                    child: Container(
                      width: 320,
                      height: 200,
                      padding: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(25),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.3),
                          width: 1.5,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Gradient Title
                          ShaderMask(
                            shaderCallback: (bounds) => LinearGradient(
                              colors: [Colors.purple, Colors.blue, Colors.cyan],
                            ).createShader(bounds),
                            child: Text(
                              "Glassy Card",
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          SizedBox(height: 15),
                          Text(
                            "Now animated with fade & slide!",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.white.withOpacity(0.9),
                            ),
                          ),
                          SizedBox(height: 20),
                          // Gradient Icon
                          ShaderMask(
                            shaderCallback: (bounds) => LinearGradient(
                              colors: [Colors.orange, Colors.red, Colors.pink],
                            ).createShader(bounds),
                            child: Icon(
                              Icons.favorite,
                              size: 40,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
