import 'dart:ffi';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart';
import 'package:pbc_rtnm/models/models2.dart';
import 'package:pbc_rtnm/views/Inwards.dart';
import 'package:pbc_rtnm/models/model.dart';
import 'package:pbc_rtnm/controller/controller.dart';
import 'package:pbc_rtnm/views/PBCmainpage.dart';
import 'package:pbc_rtnm/views/report.dart';
import 'package:pbc_rtnm/views/stocks.dart';
import 'package:dropdown_button2/dropdown_button2.dart';



class Inward extends StatefulWidget {
  final String username;
  final String officeui;
  final String gatewayEntryId;
  const Inward({super.key, required this.username,required this.gatewayEntryId,required this.officeui});

  @override
  State<Inward> createState() => _InwardState();
}

class _InwardState extends State<Inward> {
  
  final principalController = Principalcontroller();
  final TextEditingController tagno=TextEditingController();
  final TextEditingController TagUomCon=TextEditingController();
  final TextEditingController tagsnocon=TextEditingController();
  final TextEditingController tagstagcon=TextEditingController();
  final TextEditingController tagsqty=TextEditingController();
  final TextEditingController Productsearchcontroller=TextEditingController();
  final inwardcontroller=Inwardcontroller();
  final vendorcontroller=VendorControllerINW(); 
  final TextEditingController DocController = TextEditingController();
  final TextEditingController RecController = TextEditingController();
  final TextEditingController MaterialBillController=TextEditingController();
  final TextEditingController InvoiceReferenceCon=TextEditingController();
  final TextEditingController CheckedByController=TextEditingController();
  final TextEditingController RemarksController=TextEditingController();
  final TextEditingController TopSno=TextEditingController();
  final TextEditingController MaterialTagNO=TextEditingController();
  final FocusNode Keyboardfocusnode=FocusNode();
  int highlightedIndex=0;
  List<String> Filteritems=[];
  String? SelectedValueProduct;
   List<Map<String, dynamic>> rows = [];
   String? SelectedValueInward;
   String? SelectedValueprinci;
   String? SelectedValueVendors;

  @override
  void initState() {
    super.initState();
     DateTime now = DateTime.now();
    DocController.text =
        "${now.day.toString().padLeft(2, '0')}-${now.month.toString().padLeft(2, '0')}-${now.year.toString()}";
    RecController.text =
        "${now.day.toString().padLeft(2, '0')}-${now.month.toString().padLeft(2, '0')}-${now.year.toString()}";
    AddRow(); 
    ProductMaterial = "FILAMENTS";
    ProductUI();
   fetchVendors();
   FetchPrincipal();
   FetchInward();
  }

  String convertToApiFormat(String inputDate) {
  List<String> parts = inputDate.split('-');  
  String dd = parts[0].padLeft(2, '0');
  String mm = parts[1].padLeft(2, '0');
  String yyyy = parts[2];

  return "$yyyy-$mm-$dd";   
}


  String ProductMaterial="";

  Future<void> ProductUI() async{
    Productreq req=Productreq
    (
      ProductMode: "PRODUCT MASTER4CLASS", 
      ProductMatericalClassId: ProductMaterial,
      ProductUserId: widget.username
      );
      await ProductController().ProductFunction(req, basicAuth);
      setState(() {
         if(ProductController.TotalList.isNotEmpty){
        SelectedValueProduct=ProductController.TotalList.first.ProductMaterialId;
      }
      });
  }

  Future<void> fetchVendors() async {
  if (VendorControllerINW.VendorsList.isEmpty) {
    VendorMODEL req = VendorMODEL(VendorMode: "VENDOR", UserId: widget.username);
    await VendorControllerINW().VendorInward(req, basicAuth);

    if (VendorControllerINW.VendorsList.isNotEmpty) {
      SelectedValueVendors = VendorControllerINW.VendorsList.first.VendorID;
    }
  }
  setState(() {}); 
}

void clearfields(){
  MaterialBillController.clear();
  InvoiceReferenceCon.clear();
  CheckedByController.clear();
  RemarksController.clear();
  SelectedValueInward=
            Inwardcontroller.Inwardslist.first.Officetypeid;
  SelectedValueVendors=
            VendorControllerINW.VendorsList.first.VendorID;
  SelectedValueprinci=
            Principalcontroller.PrincipalTotal.first.PrincipalId;
  SelectedValueProduct=
            ProductController.TotalList.first.ProductMaterialId;
  rows.clear();
}
Future<void> FetchInward()async{
  Inwardofficereq req=
  Inwardofficereq
  (
    InwardMode: "OFFICE TYPE",
    InwardLastUpdate: "Admin"
  );
  try{
  await Inwardcontroller().Inwardfunction(req, basicAuth);
  if(Inwardcontroller.Inwardslist.isNotEmpty){
    Inwardcontroller.Inwardslist.sort((a,b){
      if(a.Officetypeid=="MDU-RT") return -1;
      if(b.Officetypeid=="MDU-RT") return 1;
      return 0;
    });
    SelectedValueInward= Inwardcontroller.Inwardslist.first.Officetypeid;
  }
  setState(() {
    
  });
  }
  catch(e){
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
  }
}

Future<void> FetchPrincipal()async{
  PrincipalReq req=
  PrincipalReq
  (
    PrincipalModel: "PRINCIPAL", 
    PrincipalLastUpdateUser: widget.username
    );
    await Principalcontroller().PrincipalFunction(req, basicAuth);
    if(Principalcontroller.PrincipalTotal.isNotEmpty){
      Principalcontroller.PrincipalTotal.sort((a, b) {
      if (a.PrincipalId == "RAMARTECH") return -1;
      if (b.PrincipalId == "RAMARTECH") return 1;
        return 0;
      });
  
      SelectedValueprinci=Principalcontroller.PrincipalTotal.first.PrincipalId;
    }
    setState(() {
      
    });
}
Future<void> MaterialUi()async{
  try{
  if(SelectedValueInward==null || SelectedValueVendors==null
  ||SelectedValueprinci==null || MaterialBillController.text.isEmpty||
  InvoiceReferenceCon.text.isEmpty||DocController.text.isEmpty||
  RecController.text.isEmpty||CheckedByController.text.isEmpty||
  RemarksController.text.isEmpty
  ){
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(
      "Header Fields are Empty"
    )));
    return;
  }
  for (var row in rows) {
  if ((row["SNO"] == null || row["SNO"].text.trim().isEmpty) ||
      ( row["Product"]==null) ||
      (row["Description"] == null || row["Description"].text.trim().isEmpty) ||
      (row["Qty"] == null || row["Qty"].text.trim().isEmpty) ||
      (row["Uom"] == null || row["Uom"].text.trim().isEmpty)
      )
       {
  ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Inward Detail Fields are Empty"))
    );
    return;
  }
} 

  String apiDocDate = convertToApiFormat(DocController.text);
  String apiRecDate = convertToApiFormat(RecController.text);

  List<MaterialInwardHeader> HeaderList=[
    MaterialInwardHeader
    (
      MatInwardIDHeader: "1", 
      PrincipalId: SelectedValueprinci??"", 
      InwardOfficeId: SelectedValueInward??"",
      VendorId: SelectedValueVendors??"", 
      MaterialBillNo: MaterialBillController.text, 
      InvoidRef: InvoiceReferenceCon.text, 
      DocumentDate: apiDocDate,
      ReceivedDate: apiRecDate,
      CheckedBy: CheckedByController.text, 
      HeaderRemarks: RemarksController.text, 
      HeaderGatewayEntryid: widget.gatewayEntryId
        )
  ];

  List<MaterialInwardDetail> DetailList=rows.map((Detailrow){
    return MaterialInwardDetail
    (
      MatInwardIDDetail:"1", 
      DetailSno: Detailrow["SNO"].text.trim(),
      DetailMaterialId: Detailrow["Product"],
      DetailDescription: Detailrow["Description"].text.trim(), 
      DetailUomId: Detailrow["Uom"].text.trim(),
      DetailQty: Detailrow["Qty"].text.trim()
      );
  }).toList();

  List<MaterialInwardTagNo> TagList = [];

for (var row in rows) {
  if (row["TagList"] != null) {
    for (var tag in row["TagList"]) {
      TagList.add(
        MaterialInwardTagNo(
          TagNoMaterialID: "1",
          MaterialDetailSno: row["SNO"].text.trim(),   
          DetailMatSno: tag["TAGPOPUPSNO"]!.text.trim(),
          DetailTagNo: tag["TAGPOPUPTAGNO"]!.text.trim(),
          DetailQty: tag["TAGPOPUPTY"]!.text.trim(),
        )
      );
    }
  }
}

  MaterialReq req=MaterialReq(
    MatMode: "INSERT",
    MatUserId: widget.username,
    MatOfficeId: widget.officeui,
    DelMatid: "",
    objclassmaterialinwardheader: HeaderList, 
    objclassmaterialinwarddetail: DetailList, 
   objclassmaterialinwardtagdetail:TagList
    );
  
  await MaterialInwardController().MaterialInwardFun(req, basicAuth);
  
  final StrInsert=MaterialInwardController.MatTotalList.first.MatSTRInsert.isNotEmpty?
  MaterialInwardController.MatTotalList.first.MatSTRInsert:"NO MESSAGE RESPONSE";
  showDialog
  (
    context: context,
    builder: (context){
      return AlertDialog(
        title: Text("BOOKING NO"),
        content: Text(StrInsert),
        actions: [
          TextButton(onPressed: (){
            Navigator.pop(context);
          }, child: Text("OK"))
        ],
      );
    });
}catch(e){
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("API FAILED")));
}
}

Widget buildaddrow(TextEditingController snoCon,
                   TextEditingController tagCon,
                   TextEditingController qtyCon) {
  return Padding(
    padding: EdgeInsets.only(bottom: 3),
    child: Column(
      children: [
        Row(
          children: [
            SizedBox(
              height: 35,
              width: 40,
              child: TextField(
                controller: snoCon,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                ),
              ),
            ),
            SizedBox(width: 5),
            SizedBox(
              height: 35,
              width: 100,
              child: TextField(
                controller: tagCon,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                ),
              ),
            ),
            SizedBox(width: 5),
            SizedBox(
              height: 35,
              width: 65,
              child: TextField(
                controller: qtyCon,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                ),
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

  void DeleteRow(int index){
    if(index==0){
      ScaffoldMessenger.of(context).showSnackBar
      (SnackBar(content: Text("First row cannot be deleted")));
      return;
    }
    setState(() {
        final row = rows.removeAt(index);
      row.forEach((Key,value){
        if(value is TextEditingController)value.dispose();
      });
      rows.remove(index);
    });
    setState(() {
      
    });
  }

  void AddRow() {

    final newRow = {
      "SNO": TextEditingController(text: (rows.length+1).toString()),
      "Product": ProductController.TotalList.isNotEmpty?ProductController.TotalList.first.ProductMaterialId:null,
      "Description": TextEditingController(),
      "Qty": TextEditingController(),
      "Uom": TextEditingController(),
      "TagNo":TextEditingController(),
      "TagList":[]
    };


    setState(() {
      rows.add(newRow);
    });
  }

  void updateSerialNumbers() {
  for (int i = 0; i < rows.length; i++) {
    rows[i]["SNO"].text = (i + 1).toString();
  }
}


  
Widget buildmainrow(int index) {
  final row=rows[index];
  return LayoutBuilder(
    builder: (context, constraints) {
      bool isPortrait = constraints.maxWidth < 600; // breakpoint

      if (isPortrait) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: 
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("S.NO",
                style: TextStyle(
                  fontWeight: FontWeight.bold
                ),),
                SizedBox(height: 5),
                SizedBox(
                  height: 35,
                  child: TextField(
                    controller: row["SNO"],
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly
                    ],
                    style: TextStyle(fontSize: 14),
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                    ),
                  ),
                )
              ],
            ),),
            SizedBox(width: 5,),
                  Expanded(child: 
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("PRODUCT",
                  style: TextStyle(
                  fontWeight: FontWeight.bold
                ),),
                SizedBox(height: 5),
                SizedBox(
                  height: 35,
                  child: TextField(
                    controller: row["Product"],
                    style: TextStyle(fontSize: 14),
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                    ),
                  ),
                )
              ],
            ),
           )   ]),
          SizedBox(height: 10,),
            Row(
              children: [
                Expanded(child: 
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("DESCRITION",
                  style: TextStyle(
                  fontWeight: FontWeight.bold
                ),),
                SizedBox(height: 5),
                SizedBox(
                  height: 35,
                  child: TextField(
                    controller: row["Description"],
                    style: TextStyle(fontSize: 14),
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                    ),
                  ),
                )
              ],
            ),),
          ]),
            SizedBox(height: 10),
              Row(
              children: [
                 Expanded(child: 
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("QTY",
                  style: TextStyle(
                  fontWeight: FontWeight.bold
                ),),
                SizedBox(height: 5),
                SizedBox(
                  height: 35,
                  child: TextField(
                    controller: row["Qty"],
                    style: TextStyle(fontSize: 14),
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                    ),
                  ),
                )
              ],
            ),),
            SizedBox(width: 5,),
                Expanded(child: 
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("UOM",
                  style: TextStyle(
                  fontWeight: FontWeight.bold
                ),),
                SizedBox(height: 5),
                SizedBox(
                  height: 35,
                  child: TextField(
                    controller: row["Uom"],
                    style: TextStyle(fontSize: 14),
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                    ),
                  ),
                )
              ],
            ),),
            SizedBox(width: 5),
            Expanded(child: 
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(""),
                SizedBox(
                  height: 35,
                  child:  IconButton(onPressed: (){
                  DeleteRow(index);
                }, icon: Icon(Icons.delete,color: Colors.red,size: 25,))
                )
              ],
            ),),
          ]),
          ],
        );
      } else {
        return 
         Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if(index==0)...[
                  Text("S.NO",
                    style: TextStyle(
                  fontWeight: FontWeight.bold
                ),),],
                  SizedBox(height: 5),
                  SizedBox(
                    height: 35,
                    child: TextField(
                      controller: row["SNO"],
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly
                      ],
                      style: TextStyle(fontSize: 14),
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                      ),
                    ),
                  )
                 ],
              ),
            ),
            SizedBox(width: 5),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if(index==0)...[
                  Text("PRODUCT",
                    style: TextStyle(
                  fontWeight: FontWeight.bold
                ),),],
                  SizedBox(height: 5),
                SizedBox(
                 height: 35,
                 child: DropdownButtonFormField2<String>(
                  focusNode: Keyboardfocusnode,
                    onMenuStateChange: (isOpen) {
                    if (isOpen) {
                    Keyboardfocusnode.requestFocus();
                   Filteritems = ProductController.TotalList
                    .map((e) => e.ProductMaterialId)
                   .toList();
                 highlightedIndex = 0;
                }
              },
                 value: ProductController.TotalList.any(
                   (e) => e.ProductMaterialId == row["Product"])
                 ? row["Product"]
                  : (ProductController.TotalList.isNotEmpty
                  ? ProductController.TotalList.first.ProductMaterialId
                  : null),
                decoration: const InputDecoration(
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
             ),
            style: const TextStyle(fontSize: 14, color: Colors.black),
             items: ProductController.TotalList.map((e) {
              return DropdownMenuItem<String>(
              
              value: e.ProductMaterialId,
              child: Text(e.ProductMaterialId),
             );
        }).toList(), 
        dropdownSearchData: DropdownSearchData(
  searchController: Productsearchcontroller,
  searchInnerWidgetHeight: 70,
  searchInnerWidget: RawKeyboardListener(
    focusNode: Keyboardfocusnode,
    autofocus: true,
    onKey: (event) {
      if (event is RawKeyDownEvent) {
        if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
          setState(() {
            if (highlightedIndex < Filteritems.length - 1) {
              highlightedIndex++;
            }
          });
        } else if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
          setState(() {
            if (highlightedIndex > 0) {
              highlightedIndex--;
            }
          });
        } else if (event.logicalKey == LogicalKeyboardKey.enter) {
          setState(() {
            row["Product"] = Filteritems[highlightedIndex];
          });
        }
      }
    },
    child: Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextField(
        controller: Productsearchcontroller,
        autofocus: true,
        decoration: const InputDecoration(
          hintText: 'Search product',
          border: OutlineInputBorder(),
          isDense: true,
        ),
        onChanged: (value) {
          setState(() {
            Filteritems = ProductController.TotalList
                .map((e) => e.ProductMaterialId)
                .where((e) =>
                    e.toLowerCase().contains(value.toLowerCase()))
                .toList();
            highlightedIndex = 0;
          });
        },
      ),
    ),
  ),
),
    onChanged: (value) async {
      setState(() {
        row["Product"] = value;
        row["Uom"].clear();
        row["Description"].clear();
      });

      Uomreq req = Uomreq(
        UomMode: "DESCUOM4MAT",
        Uommaterialid: value!,
        Uomlastupdate: "Admin",
      );

      await Uomcontroller().Uomfunction(req, basicAuth);

      if (Uomcontroller.Uomtotallist.isNotEmpty) {
        setState(() {
          row["Uom"].text =
              Uomcontroller.Uomtotallist.first.Uomid;
          row["Description"].text =
              Uomcontroller.Uomtotallist.first.Description;
             });
            }
          },
         ),
         )
          ],
              ),
            ),
            SizedBox(width: 5),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if(index==0)...[
                  Text("DESCRIPTION",
                    style: TextStyle(
                  fontWeight: FontWeight.bold
                ),),],
                  SizedBox(height: 5),
                  SizedBox(
                    height: 35,
                    child: TextField(
                      controller: row["Description"],
                      style: TextStyle(fontSize: 14),
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                      ),
                    ),
                  )
                ],
              ),
            ),
            SizedBox(width: 5),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if(index==0)...[
                  Text("QTY",
                    style: TextStyle(
                  fontWeight: FontWeight.bold
                ),),],
                  SizedBox(height: 5),
                  SizedBox(
                    height: 35,
                    child: TextField(
                      controller: row["Qty"],
                      style: TextStyle(fontSize: 14),
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                      ),
                    ),
                  )
                ],
              ),
            ),
            SizedBox(width: 5),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if(index==0)...[
                  Text("UOM",
                    style: TextStyle(
                  fontWeight: FontWeight.bold
                ),),],
                  SizedBox(height: 5),
                  SizedBox(
                    height: 35,
                    child: TextField(
                      controller: row["Uom"],
                      style: TextStyle(fontSize: 14),
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                      ),
                    ),
                  )
                  
                ],
              ),
            ),
            SizedBox(width: 5,),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if(index==0)...[
                Text("TAG",style: TextStyle(fontWeight: FontWeight.bold),),],
                SizedBox(height: 5,),
                SizedBox(
                  height: 35,
                  width: 100,
                  child: TextField(
                    decoration: InputDecoration(
                      suffixIcon: IconButton(onPressed: (){
                      MaterialTagNO.text = row["SNO"].text;
                     int count = int.tryParse(row["TagNo"].text.trim()) ?? 0;
                     List<Widget> Fields = [];
                     List<Map<String, TextEditingController>> TagControllers = [];
                     if (row["TagList"] != null && row["TagList"].length == count) {
                     for (var old in row["TagList"]) {
                     TextEditingController snoCon = old["TAGPOPUPSNO"];
                     TextEditingController tagCon = old["TAGPOPUPTAGNO"];
                     TextEditingController qtyCon = old["TAGPOPUPTY"];
                     TagControllers.add({
                       "TAGPOPUPSNO": snoCon,
                       "TAGPOPUPTAGNO": tagCon,
                       "TAGPOPUPTY": qtyCon
                      });
                     Fields.add(buildaddrow(snoCon, tagCon, qtyCon));
                }
             }
                    else {
                     for (int i = 1; i <= count; i++) {
                     TextEditingController snoCon = TextEditingController(text: i.toString());
                     TextEditingController tagCon = TextEditingController();
                     TextEditingController qtyCon = TextEditingController();
                     TagControllers.add({
                     "TAGPOPUPSNO": snoCon,
                     "TAGPOPUPTAGNO": tagCon,
                     "TAGPOPUPTY": qtyCon
                   });
                  Fields.add(buildaddrow(snoCon, tagCon, qtyCon));
                  }
                 }
                      showDialog
                      (
                        context: context,
                         builder: (context){
                          return StatefulBuilder(builder: (context,setState){
                            return
                          AlertDialog(
                            title:Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [ 
                                Row(mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SizedBox(
                                      width: 35,
                                      height: 35,
                                      child: TextField(
                                        controller: MaterialTagNO,
                                        decoration: InputDecoration(
                                          border: OutlineInputBorder(),
                                          contentPadding: EdgeInsets.all(6)
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                                SizedBox(height: 5,),
                            Row(mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text("S.NO",style: TextStyle(fontSize: 25),),
                                SizedBox(width: 5,),
                                Text("TAGNO"),
                                SizedBox(width: 5,),
                                Text("QTY")
                                ],
                            ),]),
                            content: Column(mainAxisSize: MainAxisSize.min,
                            children: Fields,
                            ),
                            actions: [
                           TextButton(
                          onPressed: () {
                          int qty = int.tryParse(row["Qty"].text.trim()) ?? 0;
                         int tagTotal = 0;
                         for (var t in TagControllers) {
                         tagTotal += int.tryParse(t["TAGPOPUPTY"]!.text.trim()) ?? 0;
                         }
                       // VALIDATION
                     if (qty != tagTotal) {
                     ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                      content: Text(
                      "Qty ($qty) must be equal to Tag Qty ($tagTotal)",
                  ),
                  ),
              );
                 return; 
                  }
               row["TagList"] = TagControllers;
                Navigator.pop(context);
              },
              child: Text("SAVE"),
            ),
          ],
             );
                 }
                 );
                    },
                  );
                      }, icon: Icon(Icons.add,size: 20,)),
                      border: OutlineInputBorder(
                      ),
                      contentPadding: EdgeInsets.symmetric(horizontal: 8,vertical: 6)
                    ),
                    controller: row["TagNo"]
         )
              )  ],
            ),
            SizedBox(width:5,),
            Column(crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if(index==0)...[
                Text(""),
                ],
                IconButton(onPressed: (){
                  DeleteRow(index);
                  updateSerialNumbers();
                }, icon: Icon(Icons.delete,color: Colors.red,))
          ],
          ),
           SizedBox(width:5,),
            Column(crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if(index==0)...[
            Text(""),],    
                IconButton(onPressed: (){
                  AddRow();
                }, icon: Icon(Icons.add,color: Colors.red,))
          ],
          )  
          ]);
      }
    },
  );
}



  @override
  Widget build(BuildContext context) {
    final isPortrait =
        MediaQuery.of(context).orientation == Orientation.portrait;
    return Scaffold(
      backgroundColor: Colors.blueGrey.shade900,
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 100, horizontal: 10), // ✅ fixed
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(children: [
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(15.0),
                    decoration: BoxDecoration(
                        color: Colors.blueGrey.shade100,
                        border: Border.all(color: Colors.white, width: 2),
                        borderRadius: BorderRadius.circular(12)),
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        bool isMobilePortrait =
                            constraints.maxWidth < 600; 
                            if (isMobilePortrait) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          Expanded(
             child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("PRINCIPAL:", style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(height: 5),
                SizedBox(
                  height: 35,
                  child: DropdownButtonFormField<String>(
                    value: SelectedValueprinci,
                    hint: Text("RAMARTECH"),
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "PRINCIPAL",
                      contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    ),
                    icon: Icon(Icons.arrow_drop_down_circle),
                    style: TextStyle(fontSize: 14, color: Colors.black),
                    items: Principalcontroller.PrincipalTotal.map((p) {
                      return DropdownMenuItem<String>(
                        value: p.PrincipalId,
                        child: Text(p.PrincipalId),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        SelectedValueprinci = value!;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("INWARD OFFICE:", style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(height: 5),
                SizedBox(
                  height: 35,
                  child: DropdownButtonFormField<String>(
                    value: SelectedValueprinci,
                    hint: Text("MDU-RT"),
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "INWARD OFFICE",
                      contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    ),
                    icon: Icon(Icons.arrow_drop_down_circle),
                    style: TextStyle(fontSize: 14, color: Colors.black),
                    items: Inwardcontroller.Inwardslist.map((p) {
                      return DropdownMenuItem<String>(
                        value: p.Officetypeid,
                        child: Text(p.Officetypeid),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        SelectedValueprinci = value!;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      SizedBox(height: 15),
      Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("VENDOR MASTER:", style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(height: 5),
                SizedBox(
                  height: 35,
                  child: DropdownButtonFormField<String>(
                    value: SelectedValueVendors,
                    hint: Text("VENDOR1"),
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    ),
                    icon: Icon(Icons.arrow_drop_down_circle),
                    style: TextStyle(fontSize: 14, color: Colors.black),
                    items: VendorControllerINW.VendorsList.map((p) {
                      return DropdownMenuItem<String>(
                        value: p.VendorID,
                        child: Text(p.VendorID ?? ""),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        SelectedValueVendors = value!;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("INVOICE REF:", style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(height: 5),
                SizedBox(
                  height: 35,
                  child: TextField(
                    style: TextStyle(fontSize: 14),
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),

      SizedBox(height: 15),
      Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("DOCUMENT DATE:", style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(height: 5),
                SizedBox(
                  height: 35,
                  child: TextField(
                    readOnly: true,
                    controller: DocController,
                    style: TextStyle(fontSize: 14),
                    decoration: InputDecoration(
                      suffixIcon: IconButton(
                        onPressed: () async {
                          DateTime? pickeddata = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime(2000),
                            lastDate: DateTime(2500),
                          );
                          if (pickeddata != null) {
                            String yy=pickeddata.year.toString();
                            String mm=pickeddata.month.toString().padLeft(2,'0');
                            String dd=pickeddata.day.toString().padLeft(2,'0');
                            setState(() {
                              DocController.text =
                                  "${pickeddata.day}/${pickeddata.month}/${pickeddata.year}";
                            });
                          }
                        },
                        icon: Icon(Icons.calendar_today),
                        iconSize: 20,
                      ),
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("RECEIVED DATE:", style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(height: 5),
                SizedBox(
                  height: 35,
                  child: TextField(
                    readOnly: true,
                    controller: RecController,
                    style: TextStyle(fontSize: 14),
                    decoration: InputDecoration(
                      suffixIcon: IconButton(
                        onPressed: () async {
                          DateTime? pickeddata = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime(2000),
                            lastDate: DateTime(2500),
                          );
                          if (pickeddata != null) {
                            setState(() {
                              RecController.text =
                                  "${pickeddata.day}/${pickeddata.month}/${pickeddata.year}";
                            });
                          }
                        },
                        icon: Icon(Icons.calendar_today),
                        iconSize: 20,
                      ),
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),

      SizedBox(height: 15),

      // --- Material Bill + Checked By ---
      Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("MATERIAL BILL:", style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(height: 5),
                SizedBox(
                  height: 35,
                  child: TextField(
                    style: TextStyle(fontSize: 14),
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("CHECKED BY:", style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(height: 5),
                SizedBox(
                  height: 35,
                  child: TextField(
                    style: TextStyle(fontSize: 14),
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ],
  );
}
                      else {
                          return Column(
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text("PRINCIPAL",
                                       style: TextStyle(
                                   fontWeight: FontWeight.bold
                                     ),),
                                     SizedBox(height: 5,),
                                        SizedBox(
                                          height: 35,
                                          child: DropdownButtonFormField<String>(
                                            isDense: true,
                                           value: SelectedValueprinci,
                                           hint: Text("RAMARTECH"),
                                           decoration: InputDecoration(
                                            border: OutlineInputBorder(),
                                            labelText: "PRINCIPAL",
                                            contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                           ),
                                           icon: Icon(Icons.arrow_drop_down_circle),
                                           style:TextStyle(
                                            fontSize: 11,
                                            color: Colors.black
                                           ),
                                           items: Principalcontroller.PrincipalTotal.map((p) {
                                           return DropdownMenuItem<String>(
                                           value: p.PrincipalId,
                                           child: Text(p.PrincipalId,
                                             overflow: TextOverflow.ellipsis,
                                           ),
                                            );
                                              }).toList(),
                                            onChanged: (value){
                                              setState(() {
                                                SelectedValueprinci=value!;
                                                });
                                            })
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text("INWARD OFFICE",
                                          style: TextStyle(
                                    fontWeight: FontWeight.bold
                                    ),),
                                    SizedBox(height: 5,),
                                        SizedBox(
                                          height: 35,
                                          child: DropdownButtonFormField<String>(
                                           value: SelectedValueInward,
                                           decoration: InputDecoration(
                                            border: OutlineInputBorder(),
                                            labelText: "INWARD OFFICE",
                                            contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                           ),
                                           icon: Icon(Icons.arrow_drop_down_circle),
                                           style:TextStyle(
                                            fontSize: 11,
                                            color: Colors.black
                                           ),
                                           items: Inwardcontroller.Inwardslist.map((p) {
                                           return DropdownMenuItem<String>(
                                           value: p.Officetypeid,
                                           child: Text(p.Officetypeid),
                                            );
                                              }).toList(),
                                            onChanged: (value){
                                              setState(() {
                                                SelectedValueInward=value!;
                                                });
                                            })
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text("VENDOR MASTER",
                                          style: TextStyle(
                                      fontWeight: FontWeight.bold
                                       ),),
                                       SizedBox(height: 5,),
                                        SizedBox(
                                          height: 35,
                                          child: DropdownButtonFormField<String>(
                                              value: SelectedValueVendors,
                                               hint: Text("Select Vendor Master"),
                                           decoration: InputDecoration(
                                            border: OutlineInputBorder(),
                                            contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                           ),
                                           icon: Icon(Icons.arrow_drop_down_circle),
                                           style:TextStyle(
                                            fontSize: 11,
                                            color: Colors.black
                                           ),
                                           items: VendorControllerINW.VendorsList.map((p) {
                                           return DropdownMenuItem<String>(
                                           value: p.VendorID,
                                           child: Text(p.VendorID??"")
                                            );
                                              }).toList(),
                                            onChanged: (value){
                                              setState(() {
                                                SelectedValueVendors=value!;
                                                });
                                            })
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(width: 10,),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text("MATERIAL BILL",
                                          style: TextStyle(
                                     fontWeight: FontWeight.bold
                                        ),),
                                        SizedBox(height: 5,),
                                        SizedBox(
                                          height: 35,
                                          child: TextField(
                                            controller: MaterialBillController,
                                            style: TextStyle(fontSize: 14),
                                            decoration: InputDecoration(
                                              border: OutlineInputBorder(),
                                              contentPadding:
                                                  EdgeInsets.symmetric(
                                                      horizontal: 8,
                                                      vertical: 6),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                    SizedBox(width: 10,),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text("GATEWAY ENTRY ID",
                                          style: TextStyle(
                                     fontWeight: FontWeight.bold
                                        ),),
                                        SizedBox(height: 5,),
                                        SizedBox(
                                          height: 35,
                                          child: TextField(
                                            readOnly: true,
                                            style: TextStyle(fontSize: 14),
                                            decoration: InputDecoration(
                                              hintText: widget.gatewayEntryId,
                                              border: OutlineInputBorder(),
                                              contentPadding:
                                                  EdgeInsets.symmetric(
                                                      horizontal: 8,
                                                      vertical: 6),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                           SizedBox(height: 15,),
                              Row(
                                children: [
                                   Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text("INVOICE REF",
                                          style: TextStyle(
                                      fontWeight: FontWeight.bold
                                       ),),
                                       SizedBox(height: 5,),
                                        SizedBox(
                                          height: 35,
                                          child: TextField(
                                            controller: InvoiceReferenceCon,
                                            style: TextStyle(fontSize: 14),
                                            decoration: InputDecoration(
                                              border: OutlineInputBorder(),
                                              contentPadding:
                                                  EdgeInsets.symmetric(
                                                      horizontal: 8,
                                                      vertical: 6),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                    SizedBox(width: 10),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text("DOCUMENT DATE",
                                          style: TextStyle(
                                        fontWeight: FontWeight.bold
                                        ),),
                                        SizedBox(height: 5,),
                                        SizedBox(
                                          height: 35,
                                          child: TextField(
                                            readOnly: true,
                                            controller: DocController,
                                            style: TextStyle(fontSize: 14),
                                            decoration: InputDecoration(
                                              suffixIcon: IconButton(
                            onPressed: ()async{
                              DateTime? pickeddata=await showDatePicker
                              (context: context,
                              initialDate: DateTime.now(),
                               firstDate: DateTime(2000), 
                               lastDate: DateTime(2500));
                               if(pickeddata!=null){
                                setState((){
                                  DocController.text=
                        "${pickeddata.day.toString().padLeft(2, '0')}-${pickeddata.month}-${pickeddata.year}";
                                });
                               }
                            }, 
                            icon: Icon
                            (Icons.calendar_today),iconSize: 20,),
                                              border: OutlineInputBorder(),
                                              contentPadding:
                                                  EdgeInsets.symmetric(
                                                      horizontal: 8,
                                                      vertical: 6),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text("RECEIVED DATE",
                                          style: TextStyle(
                                     fontWeight: FontWeight.bold
                                     ),),
                                     SizedBox(height: 5,),
                                        SizedBox(
                                          height: 35,
                                          child: TextField(
                                            readOnly: true,
                                            controller: RecController,
                                            style: TextStyle(fontSize: 14),
                                            decoration: InputDecoration(
                                              suffixIcon: IconButton(
                                            onPressed: ()async{
                                       DateTime? pickeddata=await showDatePicker
                                        (context: context,
                                       initialDate: DateTime.now(),
                                     firstDate: DateTime(2000), 
                                        lastDate: DateTime(2500));
                                      if(pickeddata!=null){
                                    setState((){
                                      RecController.text=
                                    "${pickeddata.day.toString().padLeft(2, '0')}-${pickeddata.month}-${pickeddata.year}";
                                });
                               }
                            }, 
                            icon: Icon
                            (Icons.calendar_today),iconSize: 20,),
                                              border: OutlineInputBorder(),
                                              contentPadding:
                                                  EdgeInsets.symmetric(
                                                      horizontal: 8,
                                                      vertical: 6),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text("CHECKED BY",
                                          style: TextStyle(
                                     fontWeight: FontWeight.bold
                                        ),),
                                        SizedBox(height: 5,),
                                        SizedBox(
                                          height: 35,
                                          child: TextField(
                                            controller: CheckedByController,
                                            style: TextStyle(fontSize: 14),
                                            decoration: InputDecoration(
                                              border: OutlineInputBorder(),
                                              contentPadding:
                                                  EdgeInsets.symmetric(
                                                      horizontal: 8,
                                                      vertical: 6),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                   SizedBox(width: 10),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text("REMARKS",
                                          style: TextStyle(
                                     fontWeight: FontWeight.bold
                                        ),),
                                        SizedBox(height: 5,),
                                        SizedBox(
                                          height: 35,
                                          child: TextField(
                                            controller: RemarksController,
                                            style: TextStyle(fontSize: 14),
                                            decoration: InputDecoration(
                                              border: OutlineInputBorder(),
                                              contentPadding:
                                                  EdgeInsets.symmetric(
                                                      horizontal: 8,
                                                      vertical: 6),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          );
                        }
                      },
                    ),
                  ),
                  SizedBox(height: 20),
                    Text(
                      "MATERIAL INWARD DETAIL ",
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                          color: Colors.white),
                    ),
                      ]),
                    SizedBox(height: 20),
                    Container(
                      padding: EdgeInsets.all(15.0),
                      decoration: BoxDecoration(
                        color: Colors.blueGrey.shade100,
                        border: Border.all(color: Colors.white, width: 2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child:Column(
                        children: [
                       for (int i = 0; i < rows.length; i++) ...[
                        buildmainrow(i),
                        SizedBox(height: 10),
                         ]
                        ]
                      ),
                    ),
                    SizedBox(height: 30,),
                    Center(child: 
                    Container(
                      width: 310,
                    padding: EdgeInsets.all(15.0),
                    decoration: BoxDecoration(
                        color: Colors.blueGrey.shade100,
                        border: Border.all(color: Colors.white, width: 2),
                        borderRadius: BorderRadius.circular(12)),
                          child: 
                          SingleChildScrollView(scrollDirection: Axis.horizontal,
                            child: 
                         Row(mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Column(
                              children: [
                                ElevatedButton(onPressed: ()async{
                                await MaterialUi();
                                setState(() {
                                  clearfields();
                                  AddRow();
                                });
                                }, child: Text("SAVE",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold
                                ),
                                ),
                                style: ElevatedButton.styleFrom(
                                  foregroundColor: Colors.white,
                                  backgroundColor: Colors.red
                                ),
                                )
                              ],
                            ),
                            SizedBox(width: 5,),
                            Column(
                              children: [
                                ElevatedButton(onPressed: (){
                                  setState(() {
                                    clearfields();
                                     AddRow();
                                  });
                                }, child: Text("REFRESH",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold
                                ),),
                                style: ElevatedButton.styleFrom(
                                  foregroundColor: Colors.white,
                                  backgroundColor: Colors.red
                                ),)
                              ],
                            ),
                            SizedBox(width: 5,),
                            Column(
                              children: [
                                ElevatedButton(onPressed: (){
                               setState(() {
                                 Navigator.pushReplacement
                                 (context, MaterialPageRoute(builder: (context)=>Pbcmainpage
                                 (
                                  Username: widget.username, 
                                  Officeui: widget.officeui
                                  )));
                               });
                                }, child: Text("EXIT",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold
                                ),),
                                style: ElevatedButton.styleFrom(
                                  foregroundColor: Colors.white,
                                  backgroundColor: Colors.red
                                ),)
                              ],
                            ),
                          ],
                         )
                       )
             )) ])
                )
          ),
          ),
        );
  }
}
