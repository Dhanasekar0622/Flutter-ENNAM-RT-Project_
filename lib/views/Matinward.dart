import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pbc_rtnm/models/models2.dart';
import 'package:pbc_rtnm/controller/controller.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';


class Matinward extends StatefulWidget {
  final String Matinwards;
  final String Matofficeui;
  Matinward({
    required this.Matinwards,
    required this.Matofficeui
  });
  @override
  State<Matinward> createState() => _MatinwardState();
}

class _MatinwardState extends State<Matinward> {
  final TextEditingController Fromdatecontroller = TextEditingController();
  final TextEditingController Todatecontroller = TextEditingController();
  final TextEditingController Docdatecontroller = TextEditingController();

  final ScrollController verticalController = ScrollController();
  final ScrollController horizontalController = ScrollController();
  final FocusNode Matinwardnode = FocusNode();

  final List<Map<String, String>> tabledata = [];
  int? selectedindex;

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

  Future<void> generatePdf() async {
  final pdf = pw.Document();

  pdf.addPage(
    pw.MultiPage(
      pageFormat: PdfPageFormat.a4.landscape,
      build: (context) => [
        pw.Text(
          'Material Inward Report',
          style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
        ),
        pw.SizedBox(height: 10),
        pw.Table.fromTextArray(
  border: pw.TableBorder.all(),
  headerStyle: pw.TextStyle(
    fontWeight: pw.FontWeight.bold,
    fontSize: 8,
  ),
  cellStyle: pw.TextStyle(fontSize: 8),
  headers: [
    'MT ID',
    'Vendor ID',
    'Mat Bill',
    'Invoice',
    'Doc Date',
    'Rec Date',
    'Mat ID',
    'UOM ID',
    'Tag No',
    'Tag Qty',
  ],
  data: tabledata.map((e) => [
        e["material_inward_id"] ?? "",
        e["vendor_id"] ?? "",
        e["material_bill_no"] ?? "",
        e["invoice_ref"] ?? "",
        e["document_date"] ?? "",
        e["received_date"] ?? "",
        e["material_id"] ?? "",
        e["uom_id"] ?? "",
        e["tag_no"] ?? "",
        e["tag_qty"] ?? "",
      ]).toList(),
),
      ],
    ),
  );

  await Printing.layoutPdf(
    onLayout: (PdfPageFormat format) async => pdf.save(),
  );
}


  Future<void> Fetchpage()async{
    Materialtotalreq req=Materialtotalreq
    (
      Mattotalmode: "Get_MATERIAL_DET_TOTAL",
      Mattotaluserid:  widget.Matinwards,
      MattotalOfficeid: widget.Matofficeui, 
      Mattotaldocdate: Docdatecontroller.text,
      Mattotalfromdate:Fromdatecontroller.text,
      Mattotaltodate: Todatecontroller.text,
      Mattotalpagesize:pagesize.toString(),  
      Mattotalpagenumber:currentPage.toString(), 
      Mattotallastudateuser: widget.Matinwards
      );
      await Materialtotalcontroller().Materialfunction(req, basicAuth);
      setState(() {
      int totalCount = Materialtotalcontroller.Totalcount;
      totalPages = (totalCount / pagesize).ceil();
    });
  }

  Future<void> Fetchreportpage() async {
    Matdetailreq req = Matdetailreq(
      Matemode: "GET_MATERIAL_DETAIL_PAGINATION",
      Matuserid: widget.Matinwards,
      Matofficid: widget.Matofficeui,
      Matdocdate: Docdatecontroller.text,
      Matfromdate: Fromdatecontroller.text,
      Mattodate: Todatecontroller.text,
      Matpagesize: pagesize.toString(),
      Matpageno: currentPage.toString(),
      Matuserids: widget.Matinwards
    );

    await Materialpagecontroller().Materialpagefun(req, basicAuth);
    setState(() {
      tabledata.clear();
      tabledata.addAll(
        Materialpagecontroller.Mattotallist.map((e) => {
              "material_inward_id": e.Matmaterialinwid ?? "",
              "vendor_id": e.Matvendorid ?? "",
              "material_bill_no": e.Matbillno ?? "",
              "invoice_ref": e.Matinvoice ?? "",
              "document_date":
                  (e.Matdocment ?? "").split("T").first,
              "received_date":
                  (e.Matreceived ?? "").split("T").first,
              "material_id": e.MatMaterialid ?? "",
              "uom_id": e.Matuomid ?? "",
              "tag_no": e.Mattagno ?? "",
              "tag_qty": e.Mattagty ?? "",
            }),
      );
    });
  }

  Widget buildCell(String text, double width,
      {bool isHeader = false, bool isSelected = false}) {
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
                /// FILTER ROW
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("DOCUMENT DATE",
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          SizedBox(height: 5),
                          TextField(
                            controller: Docdatecontroller,
                            readOnly: true,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                              suffixIcon: IconButton(
                                icon: Icon(Icons.calendar_today),
                                onPressed: () async {
                                  DateTime? pickedata =
                                      await showDatePicker(
                                    context: context,
                                    initialDate: DateTime.now(),
                                    firstDate: DateTime(2000),
                                    lastDate: DateTime(2500),
                                  );
                                  if (pickedata != null) {
                                    String dd = pickedata.day
                                        .toString()
                                        .padLeft(2, '0');
                                    String mm = pickedata.month
                                        .toString()
                                        .padLeft(2, '0');
                                    String yy =
                                        pickedata.year.toString();
                                    setState(() {
                                      Docdatecontroller.text =
                                          "$yy-$mm-$dd";
                                    });
                                    Fetchreportpage();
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
                                  DateTime? pickedata =
                                      await showDatePicker(
                                    context: context,
                                    initialDate: DateTime.now(),
                                    firstDate: DateTime(2000),
                                    lastDate: DateTime(2500),
                                  );
                                  if (pickedata != null) {
                                    String dd = pickedata.day
                                        .toString()
                                        .padLeft(2, '0');
                                    String mm = pickedata.month
                                        .toString()
                                        .padLeft(2, '0');
                                    String yy =
                                        pickedata.year.toString();
                                    setState(() {
                                      Fromdatecontroller.text =
                                          "$yy-$mm-$dd";
                                    });
                                    Fetchpage();
                                    Fetchreportpage();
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
                                  DateTime? pickedata =
                                      await showDatePicker(
                                    context: context,
                                    initialDate: DateTime.now(),
                                    firstDate: DateTime(2000),
                                    lastDate: DateTime(2500),
                                  );
                                  if (pickedata != null) {
                                    String dd = pickedata.day
                                        .toString()
                                        .padLeft(2, '0');
                                    String mm = pickedata.month
                                        .toString()
                                        .padLeft(2, '0');
                                    String yy =
                                        pickedata.year.toString();
                                    setState(() {
                                      Todatecontroller.text =
                                          "$yy-$mm-$dd";
                                    });
                                    Fetchreportpage();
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
                          Text("PAGE SIZE",
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          SizedBox(height: 5),
                          DropdownButtonFormField<int>(
                            value: pagesize,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                            ),
                            items: pageoption
                                .map((e) => DropdownMenuItem<int>(
                                      value: e,
                                      child: Text(e.toString()),
                                    ))
                                .toList(),
                            onChanged: (e) {
                              setState(() {
                                pagesize = e!;
                                currentPage = 1;
                              });
                              Fetchpage();
                              Fetchreportpage();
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
                    focusNode: Matinwardnode,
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
                          return KeyEventResult.handled;
                        }

                        if (event.logicalKey ==
                            LogicalKeyboardKey.arrowUp) {
                          setState(() {
                            if (selectedindex == null) {
                              selectedindex = 0;
                            } else if (selectedindex! > 0) {
                              selectedindex = selectedindex! - 1;
                            }
                          });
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
                        scrollDirection: Axis.vertical,
                        child: Scrollbar(
                          controller: horizontalController,
                          thumbVisibility: true,
                          child: SingleChildScrollView(
                            controller: horizontalController,
                            scrollDirection: Axis.horizontal,
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    buildCell("MT ID", 140,
                                        isHeader: true),
                                    buildCell("VENDOR ID", 120,
                                        isHeader: true),
                                    buildCell("MAT BILL", 100,
                                        isHeader: true),
                                    buildCell("INVOICE", 100,
                                        isHeader: true),
                                    buildCell("DOC DATE", 140,
                                        isHeader: true),
                                    buildCell("REC DATE", 140,
                                        isHeader: true),
                                    buildCell("MAT ID", 100,
                                        isHeader: true),
                                    buildCell("UOM ID", 100,
                                        isHeader: true),
                                    buildCell("TAG NO", 200,
                                        isHeader: true),
                                    buildCell("TAG QTY", 200,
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
                                    child: Row(
                                      children: [
                                        buildCell(
                                            e["material_inward_id"] ?? "",
                                            140,
                                            isSelected:
                                                selectedindex == index),
                                        buildCell(
                                            e["vendor_id"] ?? "",
                                            120,
                                            isSelected:
                                                selectedindex == index),
                                        buildCell(
                                            e["material_bill_no"] ?? "",
                                            100,
                                            isSelected:
                                                selectedindex == index),
                                        buildCell(
                                            e["invoice_ref"] ?? "",
                                            100,
                                            isSelected:
                                                selectedindex == index),
                                        buildCell(
                                            e["document_date"] ?? "",
                                            140,
                                            isSelected:
                                                selectedindex == index),
                                        buildCell(
                                            e["received_date"] ?? "",
                                            140,
                                            isSelected:
                                                selectedindex == index),
                                        buildCell(
                                            e["material_id"] ?? "",
                                            100,
                                            isSelected:
                                                selectedindex == index),
                                        buildCell(
                                            e["uom_id"] ?? "",
                                            100,
                                            isSelected:
                                                selectedindex == index),
                                        buildCell(
                                            e["tag_no"] ?? "",
                                            200,
                                            isSelected:
                                                selectedindex == index),
                                        buildCell(
                                            e["tag_qty"] ?? "",
                                            200,
                                            isSelected:
                                                selectedindex == index),
                                      ],
                                    ),
                                  );
                                }),
                                SizedBox(height: 10,),
                           ],
                            ),
                          ),
                        ),
                      ),
                    )
                  ),
                ),
                 Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                       children: [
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
                   SizedBox(width: 10,),
                   ElevatedButton(onPressed: (){
                    generatePdf();
                   }, child: Text("PDF"),
                   style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.red
                   ),
                   )
                         ],
                        ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
