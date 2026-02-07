import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pbc_rtnm/controller/controller.dart';
import 'package:pbc_rtnm/models/models2.dart';

class Delete extends StatefulWidget {
  final String Delusername;
  final String Delofficeui;
  Delete({
    required this.Delusername,
    required this.Delofficeui
  });
  @override
  State<Delete> createState() => _DeleteState();
}

class _DeleteState extends State<Delete> {
  final TextEditingController Fromdatecontroller = TextEditingController();
  final TextEditingController Todatecontroller = TextEditingController();
  final TextEditingController Docdatecontroller = TextEditingController();

  final ScrollController verticalController = ScrollController();
  final ScrollController horizontalController = ScrollController();
  final FocusNode tableFocusNode = FocusNode();

  final List<Map<String, String>> tabledata = [];

  int? Selectedindex;
  int currentPage = 1;
  int pagesize = 5;
  int totalPages = 1;
  List<int> pageoption = [5, 10, 15, 25, 50, 100];

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    String dd = now.day.toString().padLeft(2, '0');
    String mm = now.month.toString().padLeft(2, '0');
    String yy = now.year.toString();

    Fromdatecontroller.text = "$yy-$mm-$dd";
    Todatecontroller.text = "$yy-$mm-$dd";
    Docdatecontroller.text = "$yy-$mm-$dd";

    Fetchreportpage();
  }

  Future<void> Fetchpage()async{
    Reporttotalreq req=Reporttotalreq
    (
      Reporttotalmode: "Get_MATERIAL_DET_TOTAL",
      Reporttotaluserid:  widget.Delusername,
      ReporttotalOfficeid: widget.Delofficeui,
      Reporttotaldocdate: Docdatecontroller.text,
      Reporttotalfromdate:Fromdatecontroller.text,
      Reporttotaltodate: Todatecontroller.text,
      Reporttotalpagesize:pagesize.toString(),  
      Reporttotalpagenumber:currentPage.toString(), 
      Reporttotallastudateuser: widget.Delusername
      );
      await Reporttotalcontroller().Reportfunction(req,basicAuth);
      setState(() {
      int totalCount = Reporttotalcontroller.Totalcount;
      totalPages = (totalCount / pagesize).ceil();
    });
  }


  Future<void> Fetchreportpage() async {
    Reportreq req = Reportreq(
      Reportmode: "GET_MATERIAL_IN_HEAD_PAGINATION",
      Reportuserid: widget.Delusername,
      ReportOfficeid: widget.Delofficeui,
      Reportdocdate: Docdatecontroller.text,
      Reportfromdate: Fromdatecontroller.text,
      Reporttodate: Todatecontroller.text,
      Reportpagesize: pagesize.toString(),
      Reportpagenumber: currentPage.toString(),
      Reportlastudateuser: widget.Delusername
    );

    await Reportpagecontroller().Reportpagefun(req, basicAuth);

    setState(() {
      tabledata.clear();
      tabledata.addAll(
        Reportpagecontroller.Reptotallist.map((e) => {
              "material_inward_id": e.ReportMatinwid,
              "principal_id": e.Reportprincipal,
              "inward_office_id": e.ReportInwoffid,
              "vendor_id": e.Reportvendorid,
              "material_bill_no": e.ReportMatinwid,
              "invoice_ref": e.Reportinvref,
              "document_date":
                  (e.Reportresdocdate ?? "").split('T').first,
              "received_date":
                  (e.Reportresrecdate ?? "").split('T').first,
              "remarks": e.Reportremarks,
            }),
      );
    });
  }

  Future<void> Deletefuntion(String gatewayid) async {
    Reportdeletereq req = Reportdeletereq(
      Deletemode: "DELETE",
      DeleteUser: widget.Delusername,
      DelOfficeid: widget.Delofficeui,
      Delmatinwid: gatewayid,
    );
    await Reportdelcontroller().Reportdelfunction(req, basicAuth);
  }

  Widget buildCell(String text, double width,
      {bool isHeader = false, bool isSelected = false}) {
    return Container(
      width: width,
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black),
        color: isHeader
            ? Colors.red.shade300
            : isSelected
                ? Colors.amber
                : Colors.white,
      ),
      child: Text(text, style: TextStyle(fontWeight: FontWeight.bold)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey.shade900,
      body: Padding(
        padding: EdgeInsets.all(22),
        child: Container(
          width: 2000,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black),
            color: Colors.blueGrey.shade100,
          ),
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [

                /// DATE + PAGINATION ROW
                Row(
                  children: [
                    _dateField("DOCUMENT DATE", Docdatecontroller),
                    SizedBox(width: 5),
                    _dateField("FROM DATE", Fromdatecontroller),
                    SizedBox(width: 5),
                    _dateField("TO DATE", Todatecontroller),
                    SizedBox(width: 5),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("PAGE SIZE",
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          SizedBox(height: 5),
                          DropdownButtonFormField<int>(
                            value: pagesize,
                            decoration:
                                InputDecoration(border: OutlineInputBorder()),
                            items: pageoption
                                .map((e) => DropdownMenuItem(
                                      value: e,
                                      child: Text(e.toString()),
                                    ))
                                .toList(),
                            onChanged: (e) {
                              setState(() {
                                pagesize = e!;
                                currentPage = 1;
                              });
                              Fetchreportpage();
                              Fetchpage();
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 15),

                /// TABLE
                Expanded(
                  child: Focus(
                    autofocus: true,
                    focusNode: tableFocusNode,
                    onKey: (node, event) {
                      if (event is RawKeyDownEvent) {
                        if (event.logicalKey ==
                            LogicalKeyboardKey.arrowDown) {
                          setState(() {
                            if (Selectedindex == null) {
                              Selectedindex = 0;
                            } else if (Selectedindex! <
                                tabledata.length - 1) {
                              Selectedindex = Selectedindex! + 1;
                            }
                          });
                          verticalController.animateTo(
                            (Selectedindex ?? 0) * 48,
                            duration: Duration(milliseconds: 200),
                            curve: Curves.easeInOut,
                          );
                          return KeyEventResult.handled;
                        }

                        if (event.logicalKey ==
                            LogicalKeyboardKey.arrowUp) {
                          setState(() {
                            if (Selectedindex != null &&
                                Selectedindex! > 0) {
                              Selectedindex = Selectedindex! - 1;
                            }
                          });
                          verticalController.animateTo(
                            (Selectedindex ?? 0) * 48,
                            duration: Duration(milliseconds: 200),
                            curve: Curves.easeInOut,
                          );
                          return KeyEventResult.handled;
                        }
                      }
                      return KeyEventResult.ignored;
                    },
                    child: Scrollbar(
                      controller: verticalController,
                      thumbVisibility: true,
                      child: SingleChildScrollView(
                        controller: verticalController,
                        child: Scrollbar(
                          controller: horizontalController,
                          thumbVisibility: true,
                          child: SingleChildScrollView(
                            controller: horizontalController,
                            scrollDirection: Axis.horizontal,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [

                                /// HEADER
                                Row(
                                  children: [
                                    buildCell("MT ID", 140, isHeader: true),
                                    buildCell("PRINCIPAL ID", 120, isHeader: true),
                                    buildCell("OFFICE ID", 100, isHeader: true),
                                    buildCell("VENDOR ID", 100, isHeader: true),
                                    buildCell("BILL NO", 140, isHeader: true),
                                    buildCell("INVOICE REF", 140, isHeader: true),
                                    buildCell("DOC DATE", 100, isHeader: true),
                                    buildCell("REC DATE", 100, isHeader: true),
                                    buildCell("REMARKS", 200, isHeader: true),
                                  ],
                                ),

                                /// ROWS
                                ...tabledata.asMap().entries.map((entry) {
                                  int index = entry.key;
                                  var e = entry.value;
                                  return GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        Selectedindex = index;
                                      });
                                    },
                                    child: Row(
                                      children: [
                                        buildCell(e["material_inward_id"] ?? "", 140,
                                            isSelected: Selectedindex == index),
                                        buildCell(e["principal_id"] ?? "", 120,
                                            isSelected: Selectedindex == index),
                                        buildCell(e["inward_office_id"] ?? "", 100,
                                            isSelected: Selectedindex == index),
                                        buildCell(e["vendor_id"] ?? "", 100,
                                            isSelected: Selectedindex == index),
                                        buildCell(e["material_bill_no"] ?? "", 140,
                                            isSelected: Selectedindex == index),
                                        buildCell(e["invoice_ref"] ?? "", 140,
                                            isSelected: Selectedindex == index),
                                        buildCell(e["document_date"] ?? "", 100,
                                            isSelected: Selectedindex == index),
                                        buildCell(e["received_date"] ?? "", 100,
                                            isSelected: Selectedindex == index),
                                        buildCell(e["remarks"] ?? "", 200,
                                            isSelected: Selectedindex == index),
                                      ],
                                    ),
                                  );
                                }),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 5),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
          ElevatedButton(
               onPressed: () async {
              if (Selectedindex == null) {
               ScaffoldMessenger.of(context).showSnackBar(
               SnackBar(content: Text("Please select a row")),
               );
                return;
              }

            final bool? confirm = await showDialog<bool>(
             context: context,
            barrierDismissible: false,
           builder: (context) {
            return AlertDialog(
            title: Text("Confirm Delete"),
            content: Text("Are you sure you want to delete?"),
            actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false); // Cancel
              },
              child: Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, true);
              },
              child: Text("OK"),
            ),
          ],
        );
      },
    );

    if (confirm != true) return; 

    String gatewayid =
        tabledata[Selectedindex!]["material_inward_id"] ?? "";

    await Deletefuntion(gatewayid);

    setState(() {
      tabledata.removeAt(Selectedindex!);
      Selectedindex = null;
          });
            },
             child: Text("DELETE",),
             style: ElevatedButton.styleFrom(
             foregroundColor: Colors.white,
             backgroundColor: Colors.red
            ),
            ),
                SizedBox(width: 5,),
                 IconButton(
                        icon: const Icon(Icons.arrow_back_ios),
                          onPressed: currentPage > 1
                           ? () {
                                setState(() {
                                 currentPage--;
                               });
                                Fetchpage();
                                Fetchreportpage();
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
                             Fetchpage();
                             Fetchreportpage();
                            },
                            child: Container(
                           margin: const EdgeInsets.symmetric(horizontal: 4),
                           padding: const EdgeInsets.symmetric(
                           vertical: 6, horizontal: 10),
                           decoration: BoxDecoration(
                           color: i == currentPage
                              ? Colors.blue
                              : Colors.grey.shade300,
                           borderRadius: BorderRadius.circular(6),
                             ),
                          child: Text(
                          '$i',
                          style: TextStyle(
                             color: i == currentPage
                             ? Colors.white
                             : Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                       ),
                      ),
                     );
                  } else if (i == currentPage - 2 ||
                      i == currentPage + 2) {
                      return const Text("...");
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
                Fetchpage();
                Fetchreportpage();
              }
            : null,
                   ),
              ])
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// DATE FIELD WIDGET
  Widget _dateField(String label, TextEditingController controller) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(height: 5),
          TextField(
            controller: controller,
            readOnly: true,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              suffixIcon: IconButton(
                icon: Icon(Icons.calendar_today),
                onPressed: () async {
                  DateTime? picked = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(2000),
                    lastDate: DateTime(2500),
                  );
                  if (picked != null) {
                    controller.text =
                        "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";
                    Fetchreportpage();
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
