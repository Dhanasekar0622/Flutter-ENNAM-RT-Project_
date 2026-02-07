import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class demo extends StatefulWidget{
  @override
  State<demo> createState() => _demoState();
}

class _demoState extends State<demo> {
  @override
  final TextEditingController Textfieldcontroller=TextEditingController();
  List<int> numbers=[1,2,3,4,5];
  String texts="";
  Stream mysteam()async*{
    for(int i =1;i<=10;i++){
      await Future.delayed(Duration(seconds: 1));
      yield i;
    }
  }
 

  Widget build(BuildContext context) {
    return Scaffold(
      body: 
      Center(
        child: Column(
          children: [
               TextField(
                controller: Textfieldcontroller,
                decoration: InputDecoration(
                  hintText: texts,
                  border: OutlineInputBorder(
                  )
                ),
               ),
               ElevatedButton(onPressed: (){
                setState(() {
                texts="helo";
                });
               }, child: Text("OK")),
  
          ]
        )
        ),
      );
  }
}