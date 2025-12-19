import 'package:flutter/material.dart';
import 'package:stack1/Bottom%20Navigation/chat_screen.dart';

class BottomNavigationBarScreen extends StatefulWidget {
  const BottomNavigationBarScreen({super.key});

  @override
  State<BottomNavigationBarScreen> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<BottomNavigationBarScreen> {
  int _currentIndex=3;
 final List<Widget> _pages=[
    Center(child: Text('Updates Page'),),
    Center(child: Text('Calls Page'),),
    Center(child: Text('Communities Page'),),
    ChatScreen(),
    Center(child: Text('Settings Page'),),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('WhatsApp', style: TextStyle(fontSize: 25, color: Colors.green, fontWeight: FontWeight.bold),),
        actions: [
          Icon(Icons.camera_alt),
          SizedBox(width: 10,),
          PopupMenuButton<String>(
            
            itemBuilder: (BuildContext context) {
           return [ 
            PopupMenuItem(child: Text('New group')),
            PopupMenuItem(child: Text('New community')),
            PopupMenuItem(child: Text('New Broadcast lists')),
            PopupMenuItem(child: Text('Linked devices')),
            PopupMenuItem(child: Text('Starred')),
            PopupMenuItem(child: Text('Read all')),
            PopupMenuItem(child: Text('Settings')),

            ];
            
          },)
        ],
      ),
      bottomNavigationBar: Theme(
      data: Theme.of(context).copyWith(
      splashColor: Colors.transparent,   
      highlightColor: Colors.transparent, 
  ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          backgroundColor: Colors.black12,
          type: BottomNavigationBarType.fixed,
          unselectedItemColor: Colors.black,
          fixedColor: Colors.white,
          elevation: 0,
          onTap: (index){
            setState(() {
              _currentIndex=index;
            });
        
          },
          items: [
          BottomNavigationBarItem(icon: Icon(Icons.circle), label: 'Updates'),
          BottomNavigationBarItem(icon: Icon(Icons.call_rounded), label: 'Calls'),
          BottomNavigationBarItem(icon: Icon(Icons.account_circle), label: 'Communities'),
          BottomNavigationBarItem(icon: Icon(Icons.mark_unread_chat_alt_sharp), label: 'Chats'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
        ]),
      ),
      body: _pages[_currentIndex],
    );
  }  
}
