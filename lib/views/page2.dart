import 'package:flutter/material.dart';
import 'package:pbc_rtnm/controller/controller.dart';
import 'package:pbc_rtnm/models/model.dart';
import 'package:pbc_rtnm/views/page3.dart';

class Page2 extends StatefulWidget{
  final String User;
   final Function(Map<String, String>) onSaved;
  const Page2({Key? key, required this.User,required this.onSaved}) : super(key: key);
  
  @override
  Page2State createState()=>Page2State();
}
class Page2State extends State<Page2>{
  String? Selectedvalue;
  

    @override
  void initState() {
    super.initState();
    fetchPage2();
  }
  Future<void> fetchPage2([String? page2id,String? Page2user,]) async {
  Page2Model req = Page2Model(
    ModeId: "PRODUCT CLASS",
    UserId: Page2user??"",
    MaterialID: page2id??"",
    
  );

  await Page2Controller().Page2Function(req, basicAuth);

  if (Page2Controller.Page2List.isNotEmpty) {
    Selectedvalue ??= Page2Controller.Page2List.first.MaterialID;
  } else {
    Selectedvalue = null;
  }

  setState(() {}); 
}


@override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey.shade900,
      appBar: AppBar(title: Text("INWARD",style: TextStyle(
          color: Colors.blueGrey.shade900,
        fontWeight: FontWeight.bold
      ),),
       backgroundColor: Colors.blueGrey.shade100,
      ),
      body: Center(
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Container(
            width: 400,
            decoration: BoxDecoration(
               color: Colors.blueGrey.shade100,
              border: Border.all(color: Colors.white,width: 2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(padding: EdgeInsetsGeometry.all(16.0),
            child: Column(
              children: [  
                Text("என்ன வந்தது",style: 
                TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold
                ),),
                SizedBox(height: 10,),
                 ListView.builder(
                 shrinkWrap: true,
                 physics: NeverScrollableScrollPhysics(), 
                itemCount: Page2Controller.Page2List.length,
                itemBuilder: (context, index) {
                  final product = Page2Controller.Page2List[index];
                final isSelected = Selectedvalue == product.MaterialID;
                return Container(
                   margin: EdgeInsets.symmetric(vertical: 4, horizontal: 8), 
                   decoration: BoxDecoration(
                   border: Border.all(color: Colors.grey, width: 1),       
                   borderRadius: BorderRadius.circular(8),                
                   ),
                   child:ListTile(
                 title: Text(product.MaterialID ?? ""),
                  onTap: ()async {
                     final SaveDate=await Navigator.push(context,
                       MaterialPageRoute(builder: (context)=>Page3
                       (selectedItem:product.MaterialID,
                       user:widget.User,
                       onSaved: widget.onSaved)));
                       if(SaveDate!=null){
                        Navigator.pop(context,SaveDate);
                       } 
                 
                 setState(() {
                 Selectedvalue = product.MaterialID;

                 });
            },
                 ) );
                 },
            ),
                ],
            ),),
          ),
        ),
      ),
    );
  }
}