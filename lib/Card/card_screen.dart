import 'package:flutter/material.dart';

class CardScreen extends StatelessWidget {
  const CardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> foodItems = [
      {
        "name": "Margherita Pizza",
        "description":
            "Classic pizza with fresh tomatoes, mozzarella,\nand basil.",
        "price": 8.99,
        "image":
            "https://images.unsplash.com/photo-1574071318508-1cdbab80d002?q=80&w=1469&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      },
      {
        "name": "Cheeseburger",
        "description":
            "Juicy beef patty with cheddar cheese, \nlettuce, and tomato.",
        "price": 6.49,
        "image":
            "https://images.unsplash.com/photo-1572802419224-296b0aeee0d9?q=80&w=1115&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      },
      {
        "name": "Caesar Salad",
        "description":
            "Crisp romaine lettuce, parmesan, and \ncrunchy croutons.",
        "price": 5.99,
        "image":
            "https://images.unsplash.com/photo-1599021419847-d8a7a6aba5b4?q=80&w=979&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      },
      {
        "name": "Sushi Platter",
        "description": "Assorted sushi rolls with fresh fish \nand vegetables.",
        "price": 12.50,
        "image":
            "https://images.unsplash.com/photo-1625937751876-4515cd8e78bd?q=80&w=949&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      },
      {
        "name": "Pasta Alfredo",
        "description": "Creamy pasta tossed with parmesan \ncheese and garlic.",
        "price": 9.75,
        "image":
            "https://images.unsplash.com/photo-1686565510178-52c69af8be37?q=80&w=1469&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      },
      {
        "name": "Grilled Chicken",
        "description":
            "Tender chicken breast grilled to perfection\n with herbs.",
        "price": 10.25,
        "image":
            "https://images.unsplash.com/photo-1712579733874-c3a79f0f9d12?q=80&w=1470&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      },
      {
        "name": "Chocolate Cake",
        "description": "Moist chocolate sponge with \ncreamy chocolate frosting.",
        "price": 4.50,
        "image":
            "https://images.unsplash.com/photo-1586985289906-406988974504?q=80&w=1470&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text('Card Screen'),
        backgroundColor: Colors.orange,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Explore',
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),
            ),
            Expanded(
              flex: 3,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: foodItems.length,
                itemBuilder: (context, index) {
                  final item = foodItems[index];
                  return Card(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Card(
                          margin: EdgeInsets.all(10),
                          child: ClipRRect(
                            borderRadius: BorderRadiusGeometry.circular(10),
                            child: Image.network(
                              '${item['image']}',
                              fit: BoxFit.cover,
                              width: 300,
                              height: 200,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            '${item['name']}',
                            style: TextStyle(
                              fontSize: 25,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: Text(
                            '${item['description']}',
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            softWrap: true,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('${item['price']}\$', style: TextStyle(fontWeight: FontWeight.bold),),
                              SizedBox(width: 200,),
                              Container(
                                
                                decoration: BoxDecoration(
                                  color: Colors.black,
                                  shape: BoxShape.circle
                                ),
                                child: IconButton(onPressed: (){
                                 ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('${item['name']} added'))
                                 );
                                }, icon: Icon(Icons.add, color: Colors.white,))
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 2.0, left: 8),
              child: Text(
                'Best Selling',
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),
            ),
            Expanded(
              flex: 1,
              child: ListView.builder(
              itemCount: foodItems.length,
              itemBuilder: (context, index){
              final item = foodItems[index];
              return Card(
              elevation: 3, 
              child: Padding(
                padding: EdgeInsets.all(10),
                child: ListTile(
                  leading: Card(
                          child: ClipRRect(
                            borderRadius: BorderRadiusGeometry.circular(10),
                            child: Image.network(
                              '${item['image']}',
                              fit: BoxFit.cover,
                              width: 80,
                            ),
                          ),
                  ),
                  title: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('${item['name']}', style: TextStyle(fontWeight: FontWeight.bold),),
                      Text('description', style: TextStyle(fontSize: 12),),
                      ],
                  ),
                  subtitle: Text('${item['price']}\$', style: TextStyle(fontWeight: FontWeight.bold),),
                  trailing: Container(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(7)
                    ),
                    child: Icon(Icons.arrow_forward, color: Colors.white,),
                  ),
                )
              ),
            );
              },
              )),
           
          ],
        ),
      ),
    );
  }
}
