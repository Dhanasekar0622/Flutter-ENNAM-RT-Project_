import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pbc_rtnm/controller/controller.dart';
import 'package:pbc_rtnm/models/models2.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class Report extends StatefulWidget {
  final String Reportusername;
  final String Reportofficeui;
  Report({
    required this.Reportusername,
    required this.Reportofficeui
  });
  @override
  State<Report> createState() => _ReportState();
}

class _ReportState extends State<Report> {
  final TextEditingController Fromdatecontroller = TextEditingController();
  final TextEditingController Todatecontroller = TextEditingController();
  final TextEditingController Docdatecontroller = TextEditingController();

  final FocusNode ReportFocusNode = FocusNode();
  final ScrollController verticalController = ScrollController();
  final ScrollController horizontalController = ScrollController();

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

  
  Future<void> generatesPdf() async {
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
    'Principal ID'
    'Office ID'
    'Vendor ID',
    'Bill NO'
    'Invoice',
    'Doc Date',
    'Rec Date',
    'Remarks'
  ],
  data: tabledata.map((e) => [
        e["material_inward_id"] ?? "",
        e["principal_id"]??"",
        e["inward_office_id"]??"",
        e["vendor_id"] ?? "",
        e["material_bill_no"] ?? "",
        e["invoice_ref"] ?? "",
        e["document_date"] ?? "",
        e["received_date"] ?? "",
        e["remarks"]??""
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
    Reporttotalreq req=Reporttotalreq
    (
      Reporttotalmode: "Get_MATERIAL_DET_TOTAL",
      Reporttotaluserid:  widget.Reportusername,
      ReporttotalOfficeid: widget.Reportofficeui,
      Reporttotaldocdate: Docdatecontroller.text,
      Reporttotalfromdate:Fromdatecontroller.text,
      Reporttotaltodate: Todatecontroller.text,
      Reporttotalpagesize:pagesize.toString(),  
      Reporttotalpagenumber:currentPage.toString(), 
      Reporttotallastudateuser: widget.Reportusername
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
      Reportuserid: widget.Reportusername,
      ReportOfficeid: widget.Reportofficeui,
      Reportdocdate: Docdatecontroller.text,
      Reportfromdate: Fromdatecontroller.text,
      Reporttodate: Todatecontroller.text,
      Reportpagesize: pagesize.toString(),
      Reportpagenumber: currentPage.toString(),
      Reportlastudateuser: widget.Reportusername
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

                /// DATE + PAGE SIZE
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
                    focusNode: ReportFocusNode,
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
                          verticalController.animateTo(
                            (selectedindex ?? 0) * 48,
                            duration: Duration(milliseconds: 200),
                            curve: Curves.easeInOut,
                          );
                          return KeyEventResult.handled;
                        }

                        if (event.logicalKey ==
                            LogicalKeyboardKey.arrowUp) {
                          setState(() {
                            if (selectedindex != null &&
                                selectedindex! > 0) {
                              selectedindex = selectedindex! - 1;
                            }
                          });
                          verticalController.animateTo(
                            (selectedindex ?? 0) * 48,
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
                                        buildCell(e["material_inward_id"] ?? "", 140,
                                            isSelected: selectedindex == index),
                                        buildCell(e["principal_id"] ?? "", 120,
                                            isSelected: selectedindex == index),
                                        buildCell(e["inward_office_id"] ?? "", 100,
                                            isSelected: selectedindex == index),
                                        buildCell(e["vendor_id"] ?? "", 100,
                                            isSelected: selectedindex == index),
                                        buildCell(e["material_bill_no"] ?? "", 140,
                                            isSelected: selectedindex == index),
                                        buildCell(e["invoice_ref"] ?? "", 140,
                                            isSelected: selectedindex == index),
                                        buildCell(e["document_date"] ?? "", 100,
                                            isSelected: selectedindex == index),
                                        buildCell(e["received_date"] ?? "", 100,
                                            isSelected: selectedindex == index),
                                        buildCell(e["remarks"] ?? "", 200,
                                            isSelected: selectedindex == index),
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
                    generatesPdf();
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
                    Fetchpage();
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
