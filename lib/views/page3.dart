import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pbc_rtnm/controller/controller.dart';
import 'package:pbc_rtnm/models/model.dart';
import 'package:pbc_rtnm/views/page2.dart';

class Page3 extends StatefulWidget {
  final String? selectedItem;
  final String user;
  final Function(Map<String, String>) onSaved; // not nullable if required

  const Page3({
    Key? key,
    required this.selectedItem,
    required this.user,
    required this.onSaved, // required
  }) : super(key: key);
  @override
  Page3State createState()=>Page3State();
}
class Page3State extends State<Page3>{
final TextEditingController RemarksController=TextEditingController();
late TextEditingController Selectedthings;
final TextEditingController DocsController=TextEditingController();
final TextEditingController QtyController=TextEditingController();
String? SelectedValueUOM;
final uomController = UomController();

Future<void> UomUi([String? UomMAterial,String? UomUser])async{
UomModel req=UomModel
(UomMode: "UOM4CLASS",
 UomModeMaterialClassId: UomMAterial??"", 
 UomAdmin: UomUser??"", 
 UomId: "",
 );
 await UomController().UomFunction(req,basicAuth);
 if(UomController.UomList.isNotEmpty){
  SelectedValueUOM=UomController.UomList.first.UomId;
 }
 else{
  SelectedValueUOM=null;
 }
 setState(() {
   
 });
}
//ALLDETALS
Future<void> ALLDetailsSave() async {
  try {
    double qtyValue = double.tryParse(QtyController.text) ?? 0.0;

    if (DocsController.text.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Select a date")));
      return;
    }
    if (SelectedValueUOM == null || SelectedValueUOM!.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Select UOM")));
      return;
    }
    if(QtyController.text.isEmpty){
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("QTY is missing")));
      return;
    }

     if(RemarksController.text.isEmpty){
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Remarks is missing")));
      return;
    }

    AllDetailsModel reqDetails = AllDetailsModel(
      Mode:"INSERT",
      Date: DocsController.text,
      Sno: 1,
      Things: Selectedthings.text,
      Qty: qtyValue,
      UOM: SelectedValueUOM!,
      Remarks: RemarksController.text,
      DetailsUserId: widget.user
    );

    await AllDetailsController().allDetailsFun(reqDetails, basicAuth);
    
    if (AllDetailsController.detailsList.isNotEmpty) {
      String strInsert = AllDetailsController.detailsList.first.STRINSERT;
      List<String> Parts=strInsert.split('‡ð¤');
      String GWpart=Parts.length > 1 ? Parts[1] : strInsert;
      showDialog(
        context: context, 
        builder: (context){
          return AlertDialog(
            title: Text("SAVED SUCCESSFULLY"),
            content: Text("BOOKING ID : $GWpart"),
              actions: [
              TextButton(
                onPressed: () { 
                 Navigator.pop(context);
                 Navigator.pop(context,DocsController.text);
                },
                child: Text("OK"),
              ),
            ],
            
          );
          
        });
    }
     if (widget.onSaved != null) {
        Map<String, String> newItem = {
          "things": Selectedthings.text,
          "qty": QtyController.text,
          "uom": SelectedValueUOM ?? "",
          "remarks": RemarksController.text,
          "date": DocsController.text,
        };
        widget.onSaved!(newItem);
         QtyController.clear();
        RemarksController.clear();
      }
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text("Saved successfully")));

  } catch (e) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text("Error: $e")));
  }
}

@override
void initState(){
  super.initState();
  Selectedthings=TextEditingController(text: widget.selectedItem);
  UomUi(widget.selectedItem,widget.user);
  DateTime now = DateTime.now();
    DocsController.text =
        "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";
}

@override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey.shade900,
  appBar: AppBar(title: Text("DETAILS",style: TextStyle(
      color: Colors.blueGrey.shade900,
        fontWeight: FontWeight.bold
      ),),
       backgroundColor: Colors.blueGrey.shade100,
      ),
      body: Center(
        child:SingleChildScrollView(
          child: Container(
            width: 400,
            decoration: BoxDecoration(
               color: Colors.blueGrey.shade100,
              border: Border.all(color: Colors.white,width: 2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(padding: EdgeInsetsGeometry.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                      Expanded(child: Column( crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("THINGS",style: TextStyle(fontWeight: FontWeight.bold),),
                      SizedBox(height: 10,),
                      SizedBox(
                        height: 35,
                        child: 
                      TextField(
                        readOnly: true,
                        controller: Selectedthings,
                        style: TextStyle(fontSize: 14),
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                          border: OutlineInputBorder()
                        ),
                      )
                   ) ],
                  )),
                  SizedBox(width: 5,),
                  Expanded(child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("DATE",style: TextStyle(
                        fontWeight: FontWeight.bold
                      ),),
                      SizedBox(height: 10,),
                           SizedBox(
                                height: 35,
                                child: TextField(
                                  readOnly: true,
                                  controller: DocsController,
                                  style: const TextStyle(fontSize: 14,fontWeight: FontWeight.bold),
                                  decoration: const InputDecoration(
                                    suffixIcon: Icon(Icons.calendar_today, size: 20),
                                    border: OutlineInputBorder(),
                                    contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                                  ),
                                  onTap: () async {
                                    DateTime? pickedData = await showDatePicker(
                                      context: context,
                                      initialDate: DateTime.now(),
                                      firstDate: DateTime(2000),
                                      lastDate: DateTime(2500),
                                    );
                                    if (pickedData != null) {
                                      setState(() {
                                        DocsController.text =
                                            "${pickedData.year}-${pickedData.month.toString().padLeft(2, '0')}-${pickedData.day.toString().padLeft(2, '0')}";
                                      });
                                    }
                                  },
                                ),
                              ),
                    ]
                  ))
                  ],
                ),SizedBox(height: 15,),
               Row(
                children: [
                  Expanded(child: Column( crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("QTY",style: TextStyle(fontWeight: FontWeight.bold),),
                      SizedBox(height: 10,),
                      SizedBox(
                        height: 35,
                        child: 
                      TextField(
                        keyboardType: TextInputType.number,
                        inputFormatters: <TextInputFormatter>[FilteringTextInputFormatter.digitsOnly],
                      controller: QtyController,
                        style: TextStyle(fontSize: 14),
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                          border: OutlineInputBorder()
                        ),
                      )
                   ) ],
                  )),
                  SizedBox(width: 5,),
                   Expanded(child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("UOM",style: TextStyle(fontWeight: FontWeight.bold),),
                      SizedBox(height: 10,),
                      SizedBox(height: 35,
                      child: 
                            DropdownButtonFormField<String>(
                                            isExpanded: true,
                                              value: SelectedValueUOM,
                                           decoration: InputDecoration(
                                            border: OutlineInputBorder(),
                                            contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                           ),
                                           icon: Icon(Icons.arrow_drop_down_circle,size: 20,),
                                           style:TextStyle(
                                            fontSize: 14,
                                            color: Colors.black
                                           ),
                                           items: UomController.UomList.map((p) {
                                           return DropdownMenuItem<String>(
                                           value: p.UomId,
                                           child: Text(p.UomId??"")
                                            );
                                              }).toList(),
                                            onChanged: (value){
                                              setState(() {
                                                SelectedValueUOM=value!;
                                                });
                                            })
                      )   ],
                  ))
                ],
               ),
               SizedBox(height: 15,),
               Text("REMARKS",style: TextStyle(fontWeight: FontWeight.bold),),
               SizedBox(height: 10,),
               TextField(
                controller: RemarksController,
                maxLines: 6,
                style: TextStyle(fontSize: 14),
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "",
                ),
                onChanged: (value) {
                final words=value.trim().split(RegExp(r'\s+'));
                if(words.length>240){
                final trimmed = words.sublist(0, 240).join(' ');
                  RemarksController.text = trimmed;
                  RemarksController.selection = TextSelection.fromPosition(
                  TextPosition(offset: trimmed.length)
                ); }
               } ),
               SizedBox(height: 15,),
               Center(
                child: Row(mainAxisAlignment: MainAxisAlignment.center,
                  children: [
               ElevatedButton(onPressed:(){
                ALLDetailsSave();
               }, child: Text("OK"),
               style: ElevatedButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor: Colors.red
               ),),
               SizedBox(width: 40,),
               ElevatedButton(onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context){
                  return Page2(User: widget.user, onSaved:widget.onSaved);
                }));
               }, child: Text("EXIT"),
               style: ElevatedButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor: Colors.green
               ),
               )
                ]
                )
                    )
                      ],   
            ),
            ),
          ),
        ),
       )
          );
  }
}