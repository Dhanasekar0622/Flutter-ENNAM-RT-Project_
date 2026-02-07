import 'package:flutter/material.dart';
import 'package:pbc_rtnm/views/Inwards.dart';
import 'package:pbc_rtnm/views/page1.dart';

class CommonDrawer extends StatefulWidget {
  const CommonDrawer({super.key});

  @override
  State<CommonDrawer> createState() => _CommonDrawerState();
}

class _CommonDrawerState extends State<CommonDrawer> {
  @override
  
  String? username;
  String? officeui;
  String? gatewayEntryId;

  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.blueGrey.shade900,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.grey[100]),
            child: Center(
              child: Text(
                "Welcome, User!",
                style: TextStyle(fontSize: 20),
              ),
            ),
          ),

          ListTile(
            leading: Icon(Icons.arrow_downward, color: Colors.white),
            title: Text("INWARD", style: TextStyle(color: Colors.white)),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) => Inward(
                    username: username??"",
                    officeui: officeui??"",
                    gatewayEntryId: gatewayEntryId??"")
                ),
              );
            },
          ),

          ListTile(
            leading: Icon(Icons.logout, color: Colors.red),
            title: Text("Logout", style: TextStyle(color: Colors.red)),
            onTap: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}
