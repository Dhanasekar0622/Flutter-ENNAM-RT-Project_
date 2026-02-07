import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:pbc_rtnm/views/Matinward.dart';
import 'package:pbc_rtnm/views/PBCmainpage.dart';
import 'package:pbc_rtnm/views/demo.dart';
import 'package:pbc_rtnm/views/dropdown.dart';
import 'package:pbc_rtnm/views/inwards.dart';
import 'package:pbc_rtnm/views/loginviews.dart';
import 'package:pbc_rtnm/views/materialmaster.dart';
import 'package:pbc_rtnm/views/materialmodel.dart';
import 'package:pbc_rtnm/views/page1.dart';
import 'package:pbc_rtnm/views/report.dart';
import 'package:pbc_rtnm/delete.dart';
import 'dart:io';
import 'package:shared_preferences/shared_preferences.dart';


class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  HttpOverrides.global = MyHttpOverrides();

  SharedPreferences prefs = await SharedPreferences.getInstance();
  String? savedUsername = prefs.getString('username');
  bool showLogout = prefs.getBool('showLogout') ?? true; 
  String? loginuser=prefs.getString('loginuser');
  String? loginoffice=prefs.getString('loginoffice');// default true

  runApp(MyApp(
    loginuser: loginuser??"",
    loginoffice: loginoffice??"",
    savedUsername: savedUsername,
    showLogout: showLogout,
  ));
}

class MyApp extends StatelessWidget {
  final String? savedUsername;
  final bool showLogout;
  final String loginuser;
  final String loginoffice;

  const MyApp({super.key, this.savedUsername, this.showLogout = true,required this.loginuser,required this.loginoffice});

  @override
  Widget build(BuildContext context) {
    const bool isDeveloper =false;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PBC RTN',
    
      home:demo()
      /*
      (isDeveloper || savedUsername == null)
          ? login_view()
          : Page1(
             loggedInUser: savedUsername!,
            showLogout: showLogout,
            ),*/
    );
  }
}
