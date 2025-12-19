import 'package:flutter/material.dart';

class DataTableScreen extends StatelessWidget {
  const DataTableScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Data Table'),
        centerTitle: true,
        backgroundColor: Colors.greenAccent,
      ),
      body: Center(
        child: DataTable(
          columnSpacing: 30.0,
          dataRowColor: MaterialStatePropertyAll(Colors.amberAccent),
          headingRowColor: MaterialStatePropertyAll(Colors.purpleAccent),
          border: TableBorder.all(color:Colors.greenAccent),
          columns: [
          DataColumn(label: Text('Name')),
          DataColumn(label: Text('Age')),
          DataColumn(label: Text('Role')),
        ], rows: 
        
        [
          DataRow(cells:[
            DataCell(Text('Nadeem')),
            DataCell(Text('25')),
            DataCell(Text('Developer')),
          ])
        ]),),
    );
  }
}