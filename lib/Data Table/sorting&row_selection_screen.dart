import 'package:flutter/material.dart';

class SortableTableDemo extends StatefulWidget {
  @override
  _SortableTableDemoState createState() => _SortableTableDemoState();
}

class _SortableTableDemoState extends State<SortableTableDemo> {
  int _sortColumnIndex = 0;
  bool _sortAscending = true;

  List<Map<String, dynamic>> users = [
    {"id": 1, "name": "Alice", "age": 22},
    {"id": 2, "name": "Bob", "age": 28},
    {"id": 3, "name": "Charlie", "age": 25},
  ];

  void _sort<T>(Comparable<T> Function(Map u) getField, int columnIndex, bool ascending) {
    users.sort((a, b) {
      final aVal = getField(a);
      final bVal = getField(b);
      return ascending ? Comparable.compare(aVal, bVal) : Comparable.compare(bVal, aVal);
    });

    setState(() {
      _sortColumnIndex = columnIndex;
      _sortAscending = ascending;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Sortable DataTable")),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: DataTable(
          sortColumnIndex: _sortColumnIndex,
          sortAscending: _sortAscending,
          columns: [
            DataColumn(
              label: Text("ID"),
              numeric: true,
              onSort: (index, ascending) =>
                  _sort<num>((u) => u["id"], index, ascending),
            ),
            DataColumn(
              label: Text("Name"),
              onSort: (index, ascending) =>
                  _sort<String>((u) => u["name"], index, ascending),
            ),
            DataColumn(
              label: Text("Age"),
              numeric: true,
              onSort: (index, ascending) =>
                  _sort<num>((u) => u["age"], index, ascending),
            ),
          ],
          rows: users
              .map((user) => DataRow(
                    selected: user["id"] == 2, // highlight row
                    onSelectChanged: (val) {
                      print("Selected: ${user["name"]}");
                    },
                    cells: [
                      DataCell(Text("${user["id"]}")),
                      DataCell(Text(user["name"])),
                      DataCell(Text("${user["age"]}")),
                    ],
                  ))
              .toList(),
        ),
      ),
    );
  }
}
