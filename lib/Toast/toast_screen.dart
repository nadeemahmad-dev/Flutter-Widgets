import 'package:delightful_toast/delight_toast.dart';
import 'package:delightful_toast/toast/components/toast_card.dart';
import 'package:delightful_toast/toast/utils/enums.dart';
import 'package:flutter/material.dart';


class ToastScreen extends StatelessWidget {
  const ToastScreen({super.key});


  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text('Toast '),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: ElevatedButton(onPressed: (){
          DelightToastBar(builder: (context){
            return ToastCard(
              title: Text('This is Toast Notification'),
              color: Colors.blue,
              subtitle: Text('This is sub-title'),
              
              );
          }, 
          autoDismiss: true,
          position: DelightSnackbarPosition.bottom).show(
            context);
        }, child: Text('Show Toast')),
      ),
    );
  }
}