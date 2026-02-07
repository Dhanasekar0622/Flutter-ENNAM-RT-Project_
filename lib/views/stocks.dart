import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pbc_rtnm/controller/controller.dart';
import 'package:pbc_rtnm/models/models2.dart';
import 'package:pbc_rtnm/views/Inwards.dart';
import 'package:pbc_rtnm/views/page1.dart';

class stocks extends StatefulWidget {
  final String stockusername;
  final String stockoffice;
  const stocks({Key? key,required this.stockusername,required this.stockoffice}) : super(key: key);

  @override
  State<stocks> createState() => _stocksState();
}

class _stocksState extends State<stocks> {
  int? selectedindex;
  Widget? inwardpage;

  final FocusNode tableFocusNode = FocusNode(); 

  final TextEditingController Fromdatecontroller = TextEditingController();
  final TextEditingController Todatecontroller = TextEditingController();

  final List<Map<String, String>> tabledata = [];

  final ScrollController Verticalcontroller = ScrollController();
  final ScrollController Horizontalcontroller = ScrollController();

  @override
  void initState() {
    super.initState();

    final now = DateTime.timestamp();
    String dd = now.day.toString().padLeft(2, '0');
    String mm = now.month.toString().padLeft(2, '0');
    String yy = now.year.toString();

    Fromdatecontroller.text = "$yy-$mm-$dd";
    Todatecontroller.text = "$yy-$mm-$dd";

    Fetchstock();
  }

  Future<void> Fetchstock() async {
    Stockreq req = Stockreq(
      Stockmode: "GET_PENDING_GATEWAY_ENTRY_FOR_INWARD",
      Stockfromdate: Fromdatecontroller.text,
      Stocktodate: Todatecontroller.text,
    );

    await Stockcontroller().Stockfunction(req, basicAuth);

    setState(() {
      tabledata.clear();
      tabledata.addAll(
        Stockcontroller.Stocklist.map((e) => {
              "gateway_entry_id": e.Stockgateway,
              "sno": e.Stocksno.toString(),
              "received_date": e.Stockrecdate,
              "material_class_id": e.Stockthings,
              "qty": e.Stockqty.toString(),
              "remarks": e.Stockremarks,
            }),
      );
    });
  }

  Widget buildCell(
    String text,
    double width, {
    bool isHeader = false,
    bool isSelected = false,
  }) {
    return Container(
      width: width,
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black),
        color: isHeader
            ? Colors.grey.shade600
            : isSelected
                ? Colors.amber
                : Colors.white,
      ),
      child: Text(
        text,
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (inwardpage != null) {
      return inwardpage!;
    }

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
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("FROM DATE",
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          SizedBox(height: 5),
                          TextField(
                            controller: Fromdatecontroller,
                            readOnly: true,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                              suffixIcon: IconButton(
                                icon: Icon(Icons.calendar_today),
                                onPressed: () async {
                                  DateTime? pickedata = await showDatePicker(
                                    context: context,
                                    initialDate: DateTime.now(),
                                    firstDate: DateTime(2000),
                                    lastDate: DateTime(2500),
                                  );
                                  if (pickedata != null) {
                                    String dd =
                                        pickedata.day.toString().padLeft(2, '0');
                                    String mm = pickedata.month
                                        .toString()
                                        .padLeft(2, '0');
                                    String yy = pickedata.year.toString();
                                    setState(() {
                                      Fromdatecontroller.text =
                                          "$yy-$mm-$dd";
                                    });
                                    Fetchstock();
                                  }
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 5),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("TO DATE",
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          SizedBox(height: 5),
                          TextField(
                            controller: Todatecontroller,
                            readOnly: true,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                              suffixIcon: IconButton(
                                icon: Icon(Icons.calendar_today),
                                onPressed: () async {
                                  DateTime? pickedata = await showDatePicker(
                                    context: context,
                                    initialDate: DateTime.now(),
                                    firstDate: DateTime(2000),
                                    lastDate: DateTime(2500),
                                  );
                                  if (pickedata != null) {
                                    String dd =
                                        pickedata.day.toString().padLeft(2, '0');
                                    String mm = pickedata.month
                                        .toString()
                                        .padLeft(2, '0');
                                    String yy = pickedata.year.toString();
                                    setState(() {
                                      Todatecontroller.text = "$yy-$mm-$dd";
                                    });
                                    Fetchstock();
                                  }
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 5),
                    Column(
                      children: [
                        SizedBox(height: 22),
                        IconButton(
                          icon: Icon(Icons.add),
                          onPressed: () {
                            setState(() {
                              inwardpage = Page1(loggedInUser: widget.stockusername,loggedoffice: widget.stockoffice,);
                            });
                          },
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 15),
                Expanded(
                  child: Focus(
                    autofocus: true,
                    focusNode: tableFocusNode,
                    onKey: (node, event) {
                      if (event is RawKeyDownEvent) {
                        if (event.logicalKey ==
                            LogicalKeyboardKey.arrowDown) {
                          setState(() {
                             if (selectedindex == null) {
                              selectedindex = 0;
                            } else if (selectedindex! <
                                tabledata.length - 1) {
                              selectedindex = selectedindex! + 1;
                            }
                          });
                          Verticalcontroller.animateTo(
                            (selectedindex ?? 0) * 48.0,
                            duration: Duration(milliseconds: 200),
                            curve: Curves.easeInOut,
                          );
                          return KeyEventResult.handled;
                        }

                        if (event.logicalKey ==
                            LogicalKeyboardKey.arrowUp) {
                          setState(() 
                          {
                            if (selectedindex != null &&
                                selectedindex! > 0) {
                              selectedindex = selectedindex! - 1;
                            }
                          });
                          Verticalcontroller.animateTo(
                            (selectedindex ?? 0) * 48.0,
                            duration: Duration(milliseconds: 200),
                            curve: Curves.easeInOut,
                          );
                          return KeyEventResult.handled;
                        }
                      }
                      return KeyEventResult.ignored;
                    },
                    child: Scrollbar(
                      controller: Verticalcontroller,
                      thumbVisibility: true,
                      child: SingleChildScrollView(
                        controller: Verticalcontroller,
                        child: Scrollbar(
                          controller: Horizontalcontroller,
                          thumbVisibility: true,
                          child: SingleChildScrollView(
                            controller: Horizontalcontroller,
                            scrollDirection: Axis.horizontal,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    buildCell("SNO", 100, isHeader: true),
                                    buildCell("REC DATE", 120,
                                        isHeader: true),
                                    buildCell("THINGS", 130,
                                        isHeader: true),
                                    buildCell("QTY", 100, isHeader: true),
                                    buildCell("REMARKS", 630,
                                        isHeader: true),
                                  ],
                                ),

                                ...tabledata.asMap().entries.map((entry) {
                                  int index = entry.key;
                                  var e = entry.value;

                                  return GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        selectedindex = index;
                                      });
                                    },
                                    onDoubleTap: () {
                                      final gatewayEntryId =
                                          e["gateway_entry_id"];
                                      if (gatewayEntryId == null) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                              content: Text(
                                                  "Gateway Entry ID not found")),
                                        );
                                        return;
                                      }
                                      setState(() {
                                        inwardpage = Inward(
                                            officeui:widget.stockoffice,
                                            username:widget.stockusername,
                                            gatewayEntryId: gatewayEntryId);
                                      });
                                    },
                                    child: Row(
                                      children: [
                                        buildCell(e["sno"] ?? "", 100,
                                            isSelected:
                                                selectedindex == index),
                                        buildCell(
                                            e["received_date"] ?? "", 120,
                                            isSelected:
                                                selectedindex == index),
                                        buildCell(
                                            e["material_class_id"] ?? "", 130,
                                            isSelected:
                                                selectedindex == index),
                                        buildCell(e["qty"] ?? "", 100,
                                            isSelected:
                                                selectedindex == index),
                                        buildCell(e["remarks"] ?? "", 630,
                                            isSelected:
                                                selectedindex == index),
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}
