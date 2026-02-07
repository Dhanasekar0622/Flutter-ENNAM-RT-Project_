import 'dart:async';
import 'package:flutter/material.dart';
import 'package:pbc_rtnm/controller/controller.dart';
import 'package:pbc_rtnm/models/model.dart';
import 'package:pbc_rtnm/views/Inwards.dart';
import 'package:pbc_rtnm/views/PBCmainpage.dart';
import 'package:pbc_rtnm/views/common.dart';
import 'package:pbc_rtnm/views/loginviews.dart';
import 'package:pbc_rtnm/views/page2.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart';


class Page1 extends StatefulWidget {
  final String loggedInUser;
  final String loggedoffice;
  final bool showLogout;
  const Page1({Key? key, required this.loggedInUser, this.showLogout = true,required this.loggedoffice})
      : super(key: key);

  @override
  Page1State createState() => Page1State();
}

class Page1State extends State<Page1> {
  String? lastUpdateUserId;
  final TextEditingController FromDateController = TextEditingController();
  final TextEditingController ToDateController = TextEditingController();
  String? selectedRowId;
  final DeleteController deleteController = DeleteController();
  final List<Map<String, String>> tabledata = [];
  final GateController gateController = GateController();
  bool logoutbutton = true;
  String fromdateapi="";
  String todateapi="";

  @override
  void initState() {
    super.initState();
    _loadUserSettings();
    DateTime now = DateTime.now();
    String FormedData = DateFormat('dd-MMM-yy').format(now);
    FromDateController.text = FormedData;
    ToDateController.text = FormedData;
    fromdateapi = DateFormat('yyyy-MM-dd').format(now);
    todateapi = DateFormat('yyyy-MM-dd').format(now);
    GateUIFUN();
  }

  String _formedate(String dataStr){
    if(dataStr.contains('-')){
    DateTime parsedate=DateTime.parse(dataStr);
    return DateFormat('dd-MM-yy').format(parsedate);}
    else{
      return '';
    }
  }
  
  Future<void> selectfromdate(BuildContext context)async{
    final picked=await showDatePicker
    (
      context: context, 
      initialDate: DateTime.now(),
      firstDate: DateTime(2000), 
      lastDate: DateTime(2500));
      if(picked!=null){
        setState(() {
          FromDateController.text=DateFormat('dd-MMM-yyyy').format(picked);
          fromdateapi=DateFormat('yyyy-MM-dd').format(picked);
        });
        await GateUIFUN();
      }
  }
  Future<void> Todate(BuildContext context)async{
    final pickedto=await showDatePicker
    (
      context: context, 
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
       lastDate: DateTime(2500)
       );
       if(pickedto!=null){
        setState(() {
          ToDateController.text=DateFormat('dd-MMM-yyyy').format(pickedto);
         todateapi=DateFormat('yyyy-MM-dd').format(pickedto);
        });
        await GateUIFUN();
       }
  }

  Widget IdView() {
    if (selectedRowId != null) {
      final selectedRow = tabledata.firstWhere(
        (row) => row["gateway_entry_id"].toString() == selectedRowId.toString(),
        orElse: () => {},
      );

      if (selectedRow.isEmpty) return const SizedBox.shrink();

      final lastUpdateUser = selectedRow["last_update_user_id"] ?? "";
      return Text(
        "$lastUpdateUser",
        style: const TextStyle(
          fontWeight: FontWeight.bold,
        ),
      );
    } else {
      return const SizedBox.shrink();
    }
  }

 Widget _deleteButton() {
  if (selectedRowId == null) return const SizedBox.shrink();

  final selectedRow = tabledata.firstWhere(
    (row) => row["gateway_entry_id"] == selectedRowId,
    orElse: () => {},
  );
  if (selectedRow.isEmpty) return const SizedBox.shrink();

  final lastUpdate = selectedRow["last_update"] ?? "";
  final lastUser = (selectedRow["last_update_user_id"] ?? "").toString().toLowerCase();
  final loggedUser = widget.loggedInUser.toLowerCase();


  bool isTodayUpdate(String dateString) {
    if (dateString.isEmpty) return false;
    try {
      DateTime parsed;
      if (dateString.contains('-')) {
        parsed = DateTime.parse(dateString); 
      } else {
        parsed = DateFormat("dd-MMM-yyyy").parse(dateString);
      }
      final now = DateTime.now();
      return parsed.year == now.year &&
          parsed.month == now.month &&
          parsed.day == now.day;
    } catch (e) {
      return false;
    }
  }

  final isAdmin = loggedUser == "admin";

  final canDelete = isAdmin || (isTodayUpdate(lastUpdate) && lastUser == loggedUser);

  if (!canDelete) return const SizedBox.shrink();

  return ElevatedButton(
    onPressed: () async {
      await deleteEntry(selectedRowId!);
      showDialog(
        context: context,
        builder: (BuildContext) {
          return AlertDialog(
            title: const Text("ENTRY DETAILS", style: TextStyle(fontWeight: FontWeight.bold)),
            content: const Text("DELETED SUCCESSFULLY"),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text("OK"),
              ),
            ],
          );
        },
      );
    },
    style: ElevatedButton.styleFrom(
      foregroundColor: Colors.white,
      backgroundColor: Colors.red,
    ),
    child: const Text("DEL"),
  );
}



 Future<void> _loadUserSettings() async {
  final prefs = await SharedPreferences.getInstance();
  String currentUser = (prefs.getString('username') ?? '').toLowerCase();
  bool showLogoutPref = prefs.getBool('showLogout') ?? true;

  setState(() {
    logoutbutton = showLogoutPref && currentUser != widget.loggedInUser;
  });
}


  bool isToday(String rowDate) {
  if (rowDate.isEmpty) return false;

  try {
    // Convert last_update string (dd/MM/yy) to DateTime
    List<String> parts = rowDate.split('/');
    if (parts.length != 3) return false;
    int day = int.parse(parts[0]);
    int month = int.parse(parts[1]);
    int year = 2000 + int.parse(parts[2]); // '25' → 2025
    DateTime date = DateTime(year, month, day);

    DateTime now = DateTime.now();
    return date.year == now.year &&
           date.month == now.month &&
           date.day == now.day;
  } catch (_) {
    return false;
  }
}


  String SplitDate(String GetString) {
    if (GetString.isEmpty) return "";
     DateTime date=DateTime.parse(GetString);
     return "${date.day.toString().padLeft(2, '0')}/"
           "${date.month.toString().padLeft(2, '0')}/"
           "${date.year.toString().substring(2)}";
  }

  Future<void> _refreshPage() async {
    final prefs = await SharedPreferences.getInstance();
    bool updatedShowLogout = prefs.getBool('showLogout') ?? true;

    setState(() {
      tabledata.clear();
      selectedRowId = null;
    });
    logoutbutton = updatedShowLogout;

    DateTime now = DateTime.now();
     String FormedData = DateFormat('dd-MMM-yy').format(now);
    FromDateController.text = FormedData;
    ToDateController.text = FormedData;
    await GateUIFUN();
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text("Page refreshed")));
  }
  
  int currentPage = 1;
  int pageSize = 5;
  List<int> pageoption=[5,10,15,25,50,100];
  int totalPages = 1;

  Future<void> GateUIFUN() async {
  if (FromDateController.text.isEmpty || ToDateController.text.isEmpty) return;

  DateGetModel req = DateGetModel(
    GateMode: "GET GATEWAY ENTRY WITH PAGINATION",
    FromDate:fromdateapi,
    ToDate: todateapi,
    GateId: widget.loggedInUser,
    PageSize: pageSize.toString(),
    PageNumber: currentPage.toString(),
  );

  await gateController.GateFunction(req, basicAuth);

  setState(() {
    tabledata.clear();
    tabledata.addAll(
      GateController.GateList.map((e) => {
        "gateway_entry_id": e.ID,
        "date": e.GateDate,
        "things": e.GateMatid,
        "qty": e.GateQty.toString(),
        
        "uom": e.GateUom,
        "remarks": e.GateRemarks,
        "last_update": e.LastUpdateDate,
        "last_update_user_id": e.GatewaylastEntryId,
      }),
    );
  });

  // Fetch total count for pagination
  PaginationReq totalreq = PaginationReq(
    PageGateMode: "GET TOTAL",
    PageFromDate: req.FromDate,
    PageToDate: req.ToDate,
    PageGateId: req.GateId,
    PPageSize: req.PageSize,
    PPageNumber: req.PageNumber,
  );

  await PaginationController().PageinationFun(totalreq, basicAuth);

  setState(() {
    int totalCount = PaginationController.TotalCount;
    totalPages = (totalCount / pageSize).ceil();
  });
}


  Future<void> deleteEntry(String gatewaid) async {
    DeleteGatewayReq req = DeleteGatewayReq(
      DelMode: "DELETE",
      DelGateId: gatewaid,
      DelUserId: widget.loggedInUser,
    );

    await deleteController.deleteFunction(req, basicAuth);

    setState(() {
      tabledata.removeWhere((row) => row["gateway_entry_id"] == gatewaid);
      selectedRowId = null;
    });
  }

  Widget buildCell(String text, double width,
      {bool isHeader = false, bool isSelected = false,bool isbold=false}) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(8),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black),
        color: isHeader
            ? Colors.grey[300]
            : isSelected
                ? Colors.red[200]
                : Colors.white,
      ),
      child: Text(
        text,
        style: TextStyle(
            fontWeight: (isHeader || isbold) ? FontWeight.bold : FontWeight.normal,
            fontSize: isHeader?14:12
            ),
      ),
    );
  }

  void addnewItem(Map<String, String> newItem) async {
    await GateUIFUN();
  }

  void _showRemarksDialog(Map<String, String> row) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("DETAILS",
            style: TextStyle(fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(width: double.infinity,child: Divider(thickness: 2,color: Colors.black,),),
            Text("Date : ${_formedate(row['date'] ?? '')}",
            style: TextStyle(fontSize: 18),),
            Text("THINGS:${row["things"]??""}",
            style: TextStyle(fontSize: 18,
            ),),
            Text("QTY:${row["qty"]??""}",
            style: TextStyle(fontSize: 18),),
            Text("UOM:${row["uom"]??""}",
            style: TextStyle(fontSize: 18),),
            SizedBox(height: 8,),
            SizedBox(width: double.infinity,child:Divider(thickness: 2,color: Colors.black,),),
            Text("REMARKS", style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
            SizedBox(height: 8,),
             SizedBox(width: double.infinity,child:Divider(thickness: 2,color: Colors.black,),),
            Text(row['remarks'] ?? "No remarks available", style: TextStyle(fontSize: 18),),
            SizedBox(width: double.infinity,child:Divider(thickness: 2,color: Colors.black,),)
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child:
                Text("OK"),
              
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: CommonDrawer(),
      appBar: AppBar(
        title: Text(
          "ENNAM RT - ${widget.loggedInUser}",
          style: GoogleFonts.lobster(
              fontSize: 26,
              fontWeight: FontWeight.w600,
              color: Colors.blueGrey.shade900),
        ),
         automaticallyImplyLeading: false, 
        actions: [
          IconButton(
            icon: Icon(Icons.refresh, color: Colors.blueGrey.shade900),
            onPressed: () async {
              await _refreshPage();
            },
          ),
                  if (logoutbutton)
                     IconButton(
                       icon: Icon(Icons.logout, color: Colors.blueGrey.shade900),
                     onPressed: () async {
                      final prefs = await SharedPreferences.getInstance();
                     await prefs.remove('username'); 
                     await prefs.remove('showLogout'); 
                     await prefs.remove('loginuser');
                     await prefs.remove('loginoffice');
                      Navigator.pushAndRemoveUntil(
                     context,
                      MaterialPageRoute(builder: (_) => login_view(Loguserui: widget.loggedInUser,Logoffice: widget.loggedInUser)),
                     (route) => false,
              );
    },
  )

        ],
        backgroundColor: Colors.blueGrey.shade100,
        centerTitle: true,
        elevation: 8,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      backgroundColor: Colors.blueGrey.shade900,
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            width: 400,
            decoration: BoxDecoration(
              color: Colors.blueGrey.shade100,
              border: Border.all(color: Colors.white, width: 2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children:[
                Row(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Expanded(
      flex: 2,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("FROM DATE", style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 5),
          SizedBox(
            height: 38,
            child: TextField(
              readOnly: true,
              controller: FromDateController,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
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
                    FromDateController.text = DateFormat('dd-MMM-yy').format(pickedData);
                    fromdateapi = DateFormat('yyyy-MM-dd').format(pickedData);
                  });
                  await GateUIFUN();
                }
              },
            ),
          ),
        ],
      ),
    ),
    const SizedBox(width: 10),
    Expanded(
      flex: 2,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("TO DATE", style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 5),
          SizedBox(
            height: 38,
            child: TextField(
              readOnly: true,
              controller: ToDateController,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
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
                    ToDateController.text = DateFormat('dd-MMM-yy').format(pickedData);
                    todateapi = DateFormat('yyyy-MM-dd').format(pickedData);
                  });
                  await GateUIFUN();
                }
              },
            ),
          ),
        ],
      ),
    ),
    const SizedBox(width: 10),
    Expanded(
      flex: 1,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("PAGE SIZE", style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 5),
          SizedBox(
            height: 38,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black, width: 1),
                borderRadius: BorderRadius.circular(6),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<int>(
                  value: pageSize,
                  isExpanded: true, 
                  items: pageoption.map((size) {
                    return DropdownMenuItem<int>(
                      value: size,
                      child: Text(size.toString()),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        pageSize = value;
                        currentPage=1;
                      });
                      GateUIFUN();
                    }
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  ],
                    ),
                    const SizedBox(height: 10),
                    Container(
                      width: 400,
                      decoration: BoxDecoration(
                        color: Colors.blueGrey.shade100,
                        border: Border.all(color: Colors.white, width: 2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: LayoutBuilder(builder: (context, constraints) {
                        double tableWidth = constraints.maxWidth < 600
                            ? constraints.maxWidth
                            : constraints.maxWidth * 0.6;

                        return Center(
                          child: Container(
                            width: tableWidth,
                            alignment: Alignment.center,
                            padding: const EdgeInsets.all(18.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Row(
                                  children: [
                                     IdView(),
                                    const SizedBox(
                                      width: 5,
                                    ),
                                    _deleteButton(),
                                    SizedBox(
                                      width: 5,
                                    ),
                                    
                                  ],
                                ),
                                
                                SizedBox(
                                  height: 10,
                                ),
                                SizedBox(
                                  height: 300,
                                  child: SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            buildCell("DATE", 100, isHeader: true),
                                            buildCell("THINGS", 95, isHeader: true),
                                            buildCell("QTY", 80, isHeader: true),
                                            buildCell("UOM", 70, isHeader: true),
                                          ],
                                        ),
                                        const SizedBox(height: 5),
                                        SizedBox(
                                          height: 5 * 50,
                                          width: tableWidth,
                                          child: ListView.builder(
                                            physics: tabledata.length > 5
                                                ? const AlwaysScrollableScrollPhysics()
                                                : const NeverScrollableScrollPhysics(),
                                            itemCount: tabledata.length,
                                            itemBuilder: (context, index) {
                                              final row = tabledata[index];
                                              final isSelected =
                                                  row["gateway_entry_id"] ==
                                                      selectedRowId;

                                              return InkWell(
                                                onTap: () {
                                               setState(() {
                                                 if (selectedRowId == row["gateway_entry_id"]) {                                        
                                                   selectedRowId = null;
                                                   } else {
                                                  selectedRowId = row["gateway_entry_id"];
                                                         }
                                                       });
                                                     },
                                                onDoubleTap: () =>
                                                    _showRemarksDialog(row),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  children: [
                                                    buildCell(
                                                           _formedate( row["date"] ?? ""),
                                                        100,
                                                        isSelected: isSelected,
                                                        isbold :true
                                                        ),
                                                    buildCell(
                                                        row["things"] ?? "",
                                                        95,
                                                        isSelected: isSelected,
                                                        isbold: true
                                                        ),
                                                    buildCell(
                                                        row["qty"] ?? "",
                                                        80,
                                                        isbold: true,
                                                        isSelected: isSelected),
                                                    buildCell(
                                                        row["uom"] ?? "",
                                                        70,
                                                        isbold: true,
                                                        isSelected: isSelected),
                                                  ],
                                                ),
                                              );
                                            },
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 15),
             Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [

    ElevatedButton(
      onPressed: () async {
        final SavedDate = await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => Page2(
              User: widget.loggedInUser,
              onSaved: addnewItem,
            ),
          ),
        );
        if (SavedDate != null) {
          setState(() {
               DateTime date = DateTime.parse(SavedDate);
    FromDateController.text = DateFormat('dd-MM-yy').format(date);
    ToDateController.text = DateFormat('dd-MM-yy').format(date);

          });
          await GateUIFUN();
          _loadUserSettings();
        }
      },
      style: ElevatedButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: Colors.green,
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      ),
      child: const Icon(Icons.add, color: Colors.white, size: 26),
    ),
    Expanded(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios),
            onPressed: currentPage > 1
                ? () {
                    setState(() {
                      currentPage--;
                    });
                    GateUIFUN();
                  }
                : null,
          ),
          ...List.generate(totalPages, (index) {
            int i = index + 1;
            if (i == 1 ||
                i == totalPages ||
                (i >= currentPage - 1 && i <= currentPage + 1)) {
              return GestureDetector(
                onTap: () {
                  setState(() {
                    currentPage = i;
                  });
                  GateUIFUN();
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  padding:
                      const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
                  decoration: BoxDecoration(
                    color: i == currentPage
                        ? Colors.blue
                        : Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    '$i',
                    style: TextStyle(
                      color:
                          i == currentPage ? Colors.white : Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              );
            } else if (i == currentPage - 2 || i == currentPage + 2) {
              return const Text("...", style: TextStyle(fontSize: 16));
            } else {
              return const SizedBox.shrink();
            }
          }),
          IconButton(
            icon: const Icon(Icons.arrow_forward_ios),
            onPressed: currentPage < totalPages
                ? () {
                    setState(() {
                      currentPage++;
                    });
                    GateUIFUN();
                  }
                : null,
          ),
          SizedBox(width: 10,),
          ElevatedButton(onPressed: (){
            setState(() {
              Navigator.pushReplacement(context,MaterialPageRoute(builder: (context)=>
              Pbcmainpage(Username: widget.loggedInUser, Officeui: widget.loggedoffice)
              ));
            });
          }, child: Text("EXIT"),
          style: ElevatedButton.styleFrom(
            foregroundColor: Colors.white,
            backgroundColor: Colors.red
          ),
          )
        ],
      ),
    ),
  ],
)

                  
                  ]),
            ),
          ),
        ),
      ),
    );
  }
}
