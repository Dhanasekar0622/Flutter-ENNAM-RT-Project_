import 'package:flutter/material.dart';
import 'package:pbc_rtnm/delete.dart';
import 'package:pbc_rtnm/models/model.dart';
import 'package:pbc_rtnm/views/Inwards.dart';
import 'package:pbc_rtnm/controller/controller.dart';
import 'package:pbc_rtnm/views/Matinward.dart';
import 'package:pbc_rtnm/views/dropdown.dart';
import 'package:pbc_rtnm/views/loginviews.dart';
import 'package:pbc_rtnm/views/report.dart';
import 'package:pbc_rtnm/views/stocks.dart';

class Pbcmainpage extends StatefulWidget {
  final String Username;
  final String Officeui;
  const Pbcmainpage({
    required this.Username,
    required this.Officeui
  });
  @override
  State<Pbcmainpage> createState() => _PbcmainpageState();
}

class _PbcmainpageState extends State<Pbcmainpage> {
  String? MenuString;
  String? SubMenuString;
  String? selectedPage;
  String? gatewayEntryId;

  bool isDrawerOpen = true; 

  @override
  void initState() {
    super.initState();
    LoadMainpage();
  }

  String getCurrentDate() {
  final now = DateTime.now();
  return "${now.day.toString().padLeft(2, '0')}-"
         "${now.month.toString().padLeft(2, '0')}-"
         "${now.year}";
}


  Widget buildpage() {
    if (selectedPage == "INWARD") {
         return stocks(stockusername: widget.Username,stockoffice: widget.Officeui,); 
    }
    else if(selectedPage=="DELETE INWARD"){
      return Delete(Delusername: widget.Username,Delofficeui: widget.Officeui,);
    }
    else if(selectedPage=="INWARD HEAD DET"){
      return Report(Reportusername: widget.Username,Reportofficeui: widget.Officeui,);
    }
    else if(selectedPage=="INWARD DETAIL"){
      return Matinward(Matinwards: widget.Username,Matofficeui: widget.Officeui,);
    }
    return stocks(stockusername: widget.Username,stockoffice: widget.Officeui,);
  }


  // API CALL
  Future<void> LoadMainpage() async {
    MainpageReq req = MainpageReq(
      MainUSer: widget.Username,
      MainOfficeid:widget.Officeui
    );

    await MainPageController().MainPageFunction(req, basicAuth);

    setState(() {
      MenuString = MainPageController.MenuList.isNotEmpty
          ? MainPageController.MenuList.first.MenuGroupId
          : null;

      SubMenuString = MainPageController.SubMenuList.isNotEmpty
          ? MainPageController.SubMenuList.first.MenuId
          : null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey.shade900,
      appBar: AppBar(
        title:Padding(padding: EdgeInsets.all(16.0),
        child: 
        Row(
          children: [
            Text(selectedPage??"INWARD",style: TextStyle(fontWeight: FontWeight.bold),),
            Spacer(),
            Text(widget.Username,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
            SizedBox(width: 15,),
            Text(getCurrentDate(),style: TextStyle(fontSize: 20),),
              SizedBox(width: 15,),
              IconButton(onPressed: (){
                Navigator.pushReplacement(context, MaterialPageRoute(builder: 
                (context)=>Pbcmainpage(Username: widget.Username, Officeui: widget.Officeui)
                ));
              }, icon: Icon(Icons.refresh))
          ],
        ),),
         backgroundColor: Colors.blueGrey.shade100,
        leading: IconButton(
          icon: Icon(Icons.menu),
          onPressed: () {
            setState(() {
              isDrawerOpen = !isDrawerOpen;
            });
          },
        ),
      ),
      body: Row(
        children: [
          if (isDrawerOpen)
            SizedBox(
              width: 260,
              child: Drawer(
                backgroundColor: Colors.blueGrey.shade900,
                child: ListView(
                  padding: EdgeInsets.zero,
                  children: [
                    DrawerHeader(
                      decoration: BoxDecoration(color: Colors.blueGrey.shade100),
                      child: Center(
                        child: Column(
                          children: [
                            Image.asset(
                              "assets/icon/priya_icon.png",
                              height: 100
                            ),
                            SizedBox(height: 5,),
                            Text("PRIYA BRUSH CRAFTS",style: TextStyle(
                              fontWeight: FontWeight.bold
                            ),)
                          ],
                        )
                      ),
                    ),

                    ...MainPageController.MenuList.map((menu) {
                      final relatedSubMenus =
                          MainPageController.SubMenuList
                              .where((sub) =>
                                  sub.MenuGroupId == menu.MenuGroupId)
                              .toList();

                      return ExpansionTile(
                        leading: Icon(
                          menu.MenuGroupId == "MY ACCOUNT"
                              ? Icons.person
                              : Icons.swap_horiz,
                          color: Colors.white,
                        ),
                        title: Text(
                          menu.MenuGroupId,
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w500),
                        ),
                        childrenPadding: EdgeInsets.only(left: 30),
                        children: relatedSubMenus.map((sub) {
                          return ListTile(
                            leading: Icon(Icons.arrow_forward,
                                color: Colors.white),
                            title: Text(
                              sub.MenuId,
                              style: TextStyle(color: Colors.white),
                            ),
                            onTap: () {
                              setState(() {
                                if(sub.MenuId=="SWITCH USER"){
                                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>
                                  login_view
                                  (
                                    Loguserui: widget.Username ,
                                    Logoffice: widget.Officeui
                                    )
                                  ));
                                }
                                else if(sub.MenuId=="SWITCH OFFICE"){
                                  Navigator.pushReplacement(context,MaterialPageRoute(builder: 
                                  (context)=>DropdownPage(OfficeUi: widget.Officeui, UserUI: widget.Username, basicAuth: basicAuth)
                                  ));
                                }
                                else{
                                  selectedPage=sub.MenuId;
                                }
                              });
                            },
                          );
                        }).toList(),
                      );
                    }).toList(),
                  ],
                ),
              ),
            ),
          Expanded(
            child: buildpage(),
          ),
        ],
      ),
    );
  }
}
