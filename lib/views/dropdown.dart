import 'package:flutter/material.dart';
import 'package:pbc_rtnm/controller/controller.dart';
import 'package:pbc_rtnm/models/model.dart';
import 'package:pbc_rtnm/views/PBCmainpage.dart';
import 'package:pbc_rtnm/views/page1.dart';

class DropdownPage extends StatefulWidget {
  final String UserUI;
  final String OfficeUi;
  final String basicAuth;
  DropdownPage({
    required this.OfficeUi,
    required this.UserUI,
    required this.basicAuth
  });
  @override
  State<DropdownPage> createState() => _DropdownPageState();
}

class _DropdownPageState extends State<DropdownPage> {
  String? DropValue;
  List<String> Dlist = [];
  final Dropdowncontroller dropdowncontroller = Dropdowncontroller();

  @override
  void initState() {
    super.initState();
    BranchesFunction(widget.UserUI, widget.OfficeUi);
  }

  Future<void> BranchesFunction(String UserUI, String OfficeUi) async {
    DropdownReq req = DropdownReq(
      DropdownUser: UserUI,
      DropdownOfficeId: OfficeUi,
    );

    await dropdowncontroller.DropFunction(req,widget.basicAuth);

 
      if (Dropdowncontroller.DropdownList.isNotEmpty) {
        Dlist= Dropdowncontroller.DropdownList.map((e) => e.ResDropId).toList();
        DropValue = Dlist.first;  

      } else {
        DropValue = null;
      }
      setState(() {
        
      });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade900,
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            width: 400,
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              border: Border.all(color: Colors.white, width: 2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  const Text(
                    "SELECT BRANCH",
                    style: TextStyle(fontWeight: FontWeight.bold,fontSize: 14),
                  ),
                  const SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    value: DropValue,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                    ),
                    items: Dlist.map((P) {
                      return DropdownMenuItem(
                        value: P,
                        child: Text(P),
                      );
                    }).toList(),
                    onChanged: (newValue) {
                      setState(() {
                        DropValue = newValue;
                        Navigator.push(context, MaterialPageRoute(builder: (BuildContext context)=>Pbcmainpage(
                          Username: widget.UserUI,
                          Officeui: widget.OfficeUi,
                        )));
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
