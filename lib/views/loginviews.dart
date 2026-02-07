import 'package:flutter/material.dart';
import 'package:pbc_rtnm/controller/controller.dart';
import 'package:pbc_rtnm/models/model.dart';
import 'package:pbc_rtnm/views/dropdown.dart';
import 'package:pbc_rtnm/views/page1.dart';
import 'package:shared_preferences/shared_preferences.dart';

class login_view extends StatefulWidget {
  final String Loguserui;
  final String Logoffice;
  login_view({
    required this.Loguserui,
    required this.Logoffice
  });
  @override
  State<login_view> createState() => _login_viewState();
}

class _login_viewState extends State<login_view> {
  final username_controller = TextEditingController();
  final password_controller = TextEditingController();

  void showsnack(BuildContext context, String msg, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: color,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: Colors.blueGrey.shade900,
        child: Center(
          child: SingleChildScrollView(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.blueGrey.shade100,
                border: Border.all(color: Colors.white, width: 2),
                borderRadius: BorderRadius.circular(12),
              ),
              width: 400,
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  const Text(
                    "PBC LOGIN",
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        color: Colors.black),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      const Text(
                        "USERNAME",
                        style: TextStyle(color: Colors.black),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: username_controller,
                          style: const TextStyle(color: Colors.black),
                          decoration: const InputDecoration(
                            labelText: "Enter Username",
                            labelStyle: TextStyle(color: Colors.black),
                            border: OutlineInputBorder(),
                          ),
                        ),
                      )
                    ],
                  ),
                  const SizedBox(height: 15),
                  Row(
                    children: [
                      const Text(
                        "PASSWORD",
                        style: TextStyle(color: Colors.black),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: password_controller,
                          obscureText: true,
                          style: const TextStyle(color: Colors.black),
                          decoration: const InputDecoration(
                          labelText: "Enter Password",
                          labelStyle: TextStyle(color: Colors.black),
                          border: OutlineInputBorder(),
                          ),
                        ),
                      )
                    ],
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () async {
                        if (username_controller.text.isEmpty ||
                            password_controller.text.isEmpty) {
                          showsnack(
                              context, "ENTER USERNAME AND PASSWORD", Colors.red);
                          return;
                        }

                        loginmodel model = loginmodel(
                            username: username_controller.text.trim(),
                            password: password_controller.text.trim());

                        bool loginbtn =
                            await logincontroller().login(model);

                        if (loginbtn) {
                          showsnack(context, "LOGINSUCCESSFULLY",
                              Colors.deepPurple);

                          SharedPreferences prefs =
                              await SharedPreferences.getInstance();
                          await prefs.setString('username', model.username);
                          await prefs.setString('office_ui', "MDU-RT"); 

                          bool showLogout = true;
                          LogoutRequest Logreq = LogoutRequest(
                              LogoutMode: "GETUSERCONFIGDETAIL",
                              LogoutOffice: prefs.getString('office_ui')??"",
                              LogoutUserId: model.username);

                          await LogoutController()
                              .LogoutFunction(Logreq, basicAuth);

                          for (var item in LogoutController.LogoutList) {
                            if (item.UserConfigType == "LOGOUT" &&
                                item.LogResUserId.toLowerCase()== model.username.toLowerCase()) {
                              showLogout =
                                  (item.UserConfigValue.toUpperCase() == "TRUE");
                            }
                          }

                          await prefs.setBool('showLogout', showLogout);

                      Navigator.pushAndRemoveUntil(
                      context,
                    MaterialPageRoute(
                       builder: (_) => DropdownPage(
                       OfficeUi: prefs.getString('office_ui') ?? "MDU-RT",
                       UserUI: model.username, // 🔥 ACTUAL LOGGED USER
                       basicAuth: basicAuth,
                       )
                   ),
                   (route) => false, // remove all previous routes
                    );

                        } else {
                          showsnack(context, "INVALID USERNAME AND PASSWORD",
                              Colors.red);
                        }
                      },
                      child: const Text("LOGIN"),
                      style: ElevatedButton.styleFrom(
                          foregroundColor: Colors.white, backgroundColor: Colors.red),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
