import 'package:flutter/material.dart';

class Materialmaster extends StatefulWidget{
  @override
  State<Materialmaster> createState() => _MaterialmasterState();
}

class _MaterialmasterState extends State<Materialmaster> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     backgroundColor: Colors.blueGrey.shade900,
     body: Padding(padding: EdgeInsets.all(22.0),
      child: Container(
        width: 400,
        height: 400,
        decoration: BoxDecoration(
          color: Colors.blueGrey.shade100,
          border: Border.all(color: Colors.white,width: 2),
          borderRadius: BorderRadius.circular(12)
        ),
        child:Padding(padding: EdgeInsetsGeometry.all(16.0),
        child: Column(
          children: [
        Row(
          children: [
            Expanded(child: 
            Column(crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("MATERIAL ID",style: TextStyle(fontWeight: FontWeight.bold),),
                SizedBox(height: 5,),
                SizedBox(
                  height: 35,
                  child: 
                TextField(
                  decoration: InputDecoration(
                    border: OutlineInputBorder()
                  ),
                )
             ) ],
            )
            ),
            SizedBox(width: 5,),
             Expanded(child: 
            Column(crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("MATERIAL MODEL ID",style: TextStyle(fontWeight: FontWeight.bold),),
                SizedBox(height: 5,),
                SizedBox(
                  height: 35,
                  child: 
                TextField(
                  decoration: InputDecoration(
                    border: OutlineInputBorder()
                  ),
                )
             ) ],
            )
            )
          ],
        ),
        SizedBox(height: 5,),
         Row(
          children: [
            Expanded(child: 
            Column(crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("UOM",style: TextStyle(fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 5,),
                SizedBox(
                  height: 35,
                  child: 
                TextField(
                  decoration: InputDecoration(
                    border: OutlineInputBorder()
                  ),
                )
             ) ],
            )
            ),
            SizedBox(width: 5,),
             Expanded(child: 
            Column(crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("SORT ORDER",style: TextStyle(fontWeight: FontWeight.bold),),
                SizedBox(height: 5,),
                SizedBox(
                  height: 35,
                  child: 
                TextField(
                  decoration: InputDecoration(
                    border: OutlineInputBorder()
                  ),
                )
             ) ],
            )
            )
          ],
        ),
         SizedBox(height: 5,),
         Row(
          children: [
            Expanded(child: 
            Column(crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("DESCRIPTION",style: TextStyle(fontWeight: FontWeight.bold),),
                SizedBox(height: 5,),
                SizedBox(
                  height: 35,
                  child: 
                TextField(
                  decoration: InputDecoration(
                    border: OutlineInputBorder()
                  ),
                )
             ) ],
            )
            ),
          ],
        ),
        SizedBox(height: 20,),
         Row(
          children: [
          ElevatedButton(onPressed: (){

          }, child: Text("ADD"),
           style: ElevatedButton.styleFrom(
           foregroundColor: Colors.white,
          backgroundColor: Colors.red
          ),
           ),
            SizedBox(width: 5,),
            ElevatedButton(onPressed: (){

          }, child: Text("EDIT"),
           style: ElevatedButton.styleFrom(
           foregroundColor: Colors.white,
          backgroundColor: Colors.red
            ),
           ),SizedBox(width: 5,),
           ElevatedButton(onPressed: (){

          }, child: Text("DELETE"),
           style: ElevatedButton.styleFrom(
           foregroundColor: Colors.white,
          backgroundColor: Colors.red
          ),
           ),
           SizedBox(width: 5,),
           ElevatedButton(onPressed: (){

          }, child: Text("VIEW"),
           style: ElevatedButton.styleFrom(
           foregroundColor: Colors.white,
          backgroundColor: Colors.red
         ),
          )
          ],
        ),
        ]
        )
     ),
     ),
     )
      );
  }
}