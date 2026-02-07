import 'package:flutter/material.dart';

class master_page extends StatefulWidget {
  final String selectedBranch; 
  final String username;
  const master_page(
    {required this.selectedBranch, super.key,
    required this.username}); 
  @override
  State<master_page> createState() => _masterpageState();
}

class _masterpageState extends State<master_page> {
  bool MyAccount = false;

  @override
  Widget build(BuildContext context) {
  return Scaffold(
  backgroundColor: Colors.blueGrey.shade900,
  appBar: AppBar(
    title: Text(
      "PBC MAIN PAGE - ${widget.username} | ${widget.selectedBranch}",
      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
    ),
    backgroundColor: Colors.blueGrey.shade100,
  ),
  body: SingleChildScrollView(
    child: Center(
      child: Padding(
        padding: EdgeInsets.all(25.0),
        child: Column(
          children: [
              Container(  
                 decoration: BoxDecoration(
                  color: Colors.blueGrey.shade800,
                  border: Border.all(color: Colors.white, width: 2),
                  borderRadius: BorderRadius.circular(40),
                 ),
                padding: EdgeInsets.all(20),
                child: Column(
                  children: [
                    // First row of 3 icons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(
                          child: Column(
                            children: [
                            /*  IconButton(
                                icon: Icon(Icons.switch_account,
                                    size: 50, color: Colors.blue),
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => BranchDropdownPage(
                                          username: widget.username),
                                    ),
                                  );
                                },
                              ),*/
                              SizedBox(height: 5),
                              Text(
                                "Switch Office",
                                style: TextStyle(
                                    color: Colors.white, fontSize: 14),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Column(
                            children: [
                             /* IconButton(
                                icon: Icon(Icons.person,
                                    size: 50, color: Colors.blue),
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => login_view()),
                                  );
                                },
                              ),*/
                              SizedBox(height: 5),
                              Text(
                                "Switch User",
                                style: TextStyle(
                                    color: Colors.white, fontSize: 14),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Column(
                            children: [
                              IconButton(
                                icon: Icon(Icons.refresh,
                                    size: 50, color: Colors.blue),
                                onPressed: () {
                                  print("Refresh clicked");
                                },
                              ),
                              SizedBox(height: 5),
                              Text(
                                "Refresh Menu",
                                style: TextStyle(
                                    color: Colors.white, fontSize: 14),
                              ),
                            ],
                          ),
                        ),
                        
                      ],
                    ),
                    SizedBox(height: 125),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(
                          child: Column(
                            children: [
                              IconButton(
                                icon: Icon(Icons.update,
                                    size: 50, color: Colors.blue),
                                onPressed: () {
                                  print("Update clicked");
                                },
                              ),
                              SizedBox(height: 5),
                              Text(
                                "Update Profile",
                                style: TextStyle(
                                    color: Colors.white, fontSize: 14),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Column(
                            children: [
                           /*   IconButton(
                                icon: Icon(Icons.logout,
                                    size: 50, color: Colors.blue),
                                onPressed: () {
                                  print("Logout clicked");
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => login_view()),
                                  );
                                },
                              ),*/
                              SizedBox(height: 5),
                              Text(
                                "Logout",
                                style: TextStyle(
                                    color: Colors.white, fontSize: 14),
                              ),
                            ],
                          ),
                        ),
                          Expanded(
                          child: Column(
                            children: [
                            /*  IconButton(
                                icon: Icon(Icons.dashboard_customize,
                                    size: 50, color: Colors.blue),
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => login_view()),
                                  );
                                },
                              ),*/
                              SizedBox(height: 5),
                              Text(
                                "MASTER PAGE",
                                style: TextStyle(
                                    color: Colors.white, fontSize: 14),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 120,),
                       Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(
                          child: Column(
                            children: [
                           /*   IconButton(
                                icon: Icon(Icons.inbox,
                                    size: 50, color: Colors.blue),
                                onPressed: () {
                                 Navigator.push
                                 (context, MaterialPageRoute(builder: (context)=>Inward()));
                                },
                              ),*/
                              SizedBox(height: 5),
                              Text(
                                "INWARD",
                                style: TextStyle(
                                    color: Colors.white, fontSize: 14),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Column(
                            children: [
                           /*   IconButton(
                                icon: Icon(Icons.outbox,
                                    size: 50, color: Colors.blue),
                                onPressed: () {
                                  Navigator.push
                                  (context, MaterialPageRoute(builder: (context)=>OutWard()));
                                },
                              ),*/
                              SizedBox(height: 5),
                              Text(
                                "OUTWARD",
                                style: TextStyle(
                                    color: Colors.white, fontSize: 14),
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Column(
                            children: [
                              IconButton(
                                icon: Icon(Icons.storage,
                                    size: 50, color: Colors.blue),
                                onPressed: () {
                                  print("Refresh clicked");
                                },
                              ),
                              SizedBox(height: 5),
                              Text(
                                "STOCK DETAILS",
                                style: TextStyle(
                                    color: Colors.white, fontSize: 14),
                              ),
                            ],
                          ),
                        ),
                        
                      ],
                    ),

                  ],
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
