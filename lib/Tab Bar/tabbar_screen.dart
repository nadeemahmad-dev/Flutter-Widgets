import 'package:flutter/material.dart';

class TabBarScreen extends StatefulWidget {
  const TabBarScreen({super.key});

  @override
  State<TabBarScreen> createState() => _TabBarScreenState();
}

class _TabBarScreenState extends State<TabBarScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 10,
      child: Scaffold(
        body: Column(
          children: [
            Container(
              height: 200,
              color: Colors.orange,
              child: Center(
                child: Text(
                  "Top Section",
                  style: TextStyle(fontSize: 22, color: Colors.white),
                ),
              ),
            ),

            Container(
              child: TabBar(
                indicatorColor: Colors.amber, // underline
                indicatorWeight: 4, // underline thickness
                indicatorPadding: EdgeInsets.all(5),
                labelColor: Colors.blue, // selected text color
                unselectedLabelColor: Colors.grey, // not selected
                labelStyle: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
                isScrollable: true,
                tabs: [
                  Tab(text: "Pizza"),
                  Tab(text: "Burger"),
                  Tab(text: "Chicken"),
                  Tab(text: "Biryani"),
                  Tab(text: "Salad"),
                  Tab(text: "Pasta"),
                  Tab(text: "Motton"),
                  Tab(text: "Tea"),
                  Tab(text: "Sabzi"),
                  Tab(text: "Fish"),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  Center(child: Text("Pizza Category")),
                  Center(child: Text("Burger Category")),
                  Center(child: Text("Chicken Category")),
                  Center(child: Text("Biryani Category")),
                  Center(child: Text("Salad Category")),
                  Center(child: Text("Past Category")),
                  Center(child: Text("Motton Category")),
                  Center(child: Text("Tea Category")),
                  Center(child: Text("Sabzi Category")),
                  Center(child: Text("Fish Category")),
                ],
              ),
            ),
            Container(
              height: 100,
              color: Colors.green,
              child: Center(
                child: Text(
                  "Bottom Section",
                  style: TextStyle(fontSize: 22, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
