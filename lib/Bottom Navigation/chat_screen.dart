import 'package:flutter/material.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<int> unreadCounters = [
      2, 0, 5, 1, 0, 3, 0, 7, 0,
    ];
    final List<String> names = [
      'Nadeem',
      'Ali',
      'Rehman',
      'Anees',
      'Abd',
      'Ahmad',
      'Noor',
      'Shahzad',
      'Adeel'
    ];
    List<String> messageTimes = [
      "12:05 PM",
      "11:45 AM",
      "10:30 AM",
      "Yesterday",
      "11:50 PM",
      "09:20 PM",
      "Yesterday",
      "08:15 AM",
      "12:00 AM",
    ];

    return ListView.builder(
      itemCount: names.length, // ✅ very important
      itemBuilder: (context, index) {
        return ListTile(
          leading: CircleAvatar(
            backgroundImage: AssetImage('assets/images/image 2.png'),
          ),
          title: Text(names[index]),
          subtitle: Text('ok'),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(messageTimes[index]),
              unreadCounters[index] == 0
                  ? SizedBox.shrink()
                  : Container(
                      margin: EdgeInsets.only(top: 4),
                      padding: EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                        
                      ),
                      child: Text(
                        '${unreadCounters[index]}',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      ),
                    ),
            ],
          ),
        );
      },
    );
  }
}
