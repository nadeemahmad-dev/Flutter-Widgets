import 'package:flutter/material.dart';

class DropdownScreen extends StatefulWidget {
  const DropdownScreen({super.key});

  @override
  State<DropdownScreen> createState() => _DropdownScreenState();
}

class _DropdownScreenState extends State<DropdownScreen> {
  @override
  Widget build(BuildContext context) {
    final List<String> countries = [
    'Pakistan',
    'India',
    'Bangladesh',
    'Sri Lanka',
    'Nepal',
    'Afghanistan',
    'China',
    'USA',
    'UK',
  ];
    String selectedCountry = 'Pakistan';
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dropdown Button'),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: DropdownButtonFormField<String>(
            
            value: selectedCountry,
            decoration: InputDecoration(
                fillColor: Colors.white,
                filled: true,
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.white,
                    width: 2,
                  ),
                ),
                labelText: "Select Country",
                border: OutlineInputBorder(

                ),
              ),
            onChanged: (String? newValue) {
              setState(() {
                selectedCountry = newValue!;
              });
            },
            items: countries.map((country){
              return DropdownMenuItem(
                value: country,
                child: Text(country),
              );
            }).toList(),),
        )
      ),
    );
  }
}