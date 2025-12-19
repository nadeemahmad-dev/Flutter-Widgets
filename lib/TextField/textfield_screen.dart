import 'package:flutter/material.dart';

class TextFormFieldScreen extends StatefulWidget {
  const TextFormFieldScreen({super.key});

  @override
  State<TextFormFieldScreen> createState() => _TextEditingScreenState();
}

class _TextEditingScreenState extends State<TextFormFieldScreen> {
  final _formKey= GlobalKey<FormState>();
  final TextEditingController _emailController= TextEditingController();
  final TextEditingController _passwordController= TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Login'),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Form(
          key: _formKey,
          child:Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextFormField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              cursorColor: Colors.blue,
              decoration: InputDecoration(
                hintText: 'Enter Email',
                prefixIcon: Icon(Icons.email, color: Colors.blue,),
                filled: true,
                fillColor: Colors.grey.shade200,
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none
                ),
              ),
              validator: (value) {
                if(value==null || value.isEmpty){
                 return "Email is required";
                }
                if(!value.contains('@')){
                  return "Enter a valid email";
                }
                return null;
              },
            ),
            SizedBox(height: 10,),
            TextFormField(
              controller: _passwordController,
              keyboardType: TextInputType.numberWithOptions(),
              obscureText: true,
              cursorColor: Colors.blue,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.key, color: Colors.blue,),
                hintText: 'Enter Password',
                suffixIcon: Icon(Icons.remove_red_eye, color: Colors.blue,),
                filled: true,
                fillColor: Colors.grey.shade200,
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none
                ),
              ),
              validator: (value) {
                if(value==null || value.isEmpty){
                 return "Password is required";
                }
                if(value.length < 6){
                  return "Password must be at least 6 characters";
                }
                return null;
              }
            ),
            SizedBox(height: 15,),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                fixedSize: Size(300, 50),
                backgroundColor: Colors.blue,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(10)
                )
              ),
              onPressed: (){
              if(_formKey.currentState!.validate()){
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Login Successful!'))
                );
              }
              }, child: Text('Login', style: TextStyle(color: Colors.black),))
          ],
        ),)
      ),
    );
  }
}