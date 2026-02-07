import 'package:flutter/material.dart';
import 'package:pbc_rtnm/models/model.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:pbc_rtnm/models/models2.dart';

String basicAuth =
    'Basic ' + base64Encode(utf8.encode('pbcapi:rt@pbc321'));


class Page2Controller{
  static List<Page2Model> Page2List=[];
  final Page2Url="https://www.ramartech.info/PBCAPI/Master/api/MasterForHeader";
  Future<void> Page2Function(Page2Model Page2Variable, String basicAuth)async{
    final Page2response=await http.post(Uri.parse(Page2Url),
           headers: {
          'Authorization': basicAuth,
          'Content-Type': 'application/json'
            },
           body: jsonEncode(Page2Variable.toJson())
    );
    try{
      if(Page2response.statusCode==200){
        Map<String,dynamic> DataRes=jsonDecode(Page2response.body);
        List<dynamic> Data=DataRes["ObjClsProductClass"];
        Page2List=Data.map((e)=>Page2Model.fromJson(e)).toList();
      }
      else{
        print("Status failed");
      }
    }
    catch(e){
      print("network error");
    }
  }
}

class UomController{
  static List<UomModel> UomList=[];
  final UomApi="https://www.ramartech.info/PBCAPI/Master/api/MasterForHeader";
  Future<void> UomFunction(UomModel UomModelFun,String basicAuth)async{
    final UomRes=await http.post(Uri.parse(UomApi),
    headers: {
       'Authorization': basicAuth,
       'Content-Type': 'application/json'
    },
    body: jsonEncode(UomModelFun.toJson())
    );
    if(UomRes.statusCode==200){
      Map<String,dynamic> UomData=jsonDecode(UomRes.body);
      List<dynamic> DataList=UomData["ObjClsUom"];
      UomList=DataList.map((e)=>UomModel.fromJson(e)).toList();
    }
  }
}
class AllDetailsController {
  static List<AllDetailsResponse> detailsList = [];
  final detailsApi ="https://www.ramartech.info/PBCAPI/GateWayEntry/api/GateWayEntry";

  Future<void> allDetailsFun(AllDetailsModel request, String basicAuth) async {
    final response = await http.post(
      Uri.parse(detailsApi),
      headers: {
        'Authorization': basicAuth,
        'Content-Type': 'application/json',
      },
      body: jsonEncode(request.toJson()),
    );

    if (response.statusCode == 200) {
      Map<String, dynamic> allData = jsonDecode(response.body);

      if (allData.containsKey("strInsert")) {
        detailsList.clear();
        detailsList.add(AllDetailsResponse.fromJson(allData));
      } else {
        throw Exception("Invalid response format: $allData");
      }
    } else {
      throw Exception(
          "Failed to insert details: ${response.statusCode} | ${response.body}");
    }
  }
}
class GateController{
  static List<DateGetres> GateList=[];
  final GateApi="https://www.ramartech.info/PBCAPI/GateWayEntry/api/PendingGateWayWithPagination";
  Future<void> GateFunction(DateGetModel DateReq,String basicAuth)async{
    final GateRes=await http.post(Uri.parse(GateApi),
    headers: {
        'Authorization': basicAuth,
        'Content-Type': 'application/json',
      },
    body: jsonEncode(DateReq.toJson()),
    );
    if(GateRes.statusCode==200){
      Map<String,dynamic> GateData=jsonDecode(GateRes.body);
      List<dynamic> DatasGate=GateData['ObjClsGateWayEntry'];
      GateList=DatasGate.map((e)=>DateGetres.fromJson(e)).toList();
    }
  }
}
class DeleteController {
  static List<DeleteGatewayRes> deleteList = [];
  final String deleteApi = "https://www.ramartech.info/PBCAPI/GateWayEntry/api/GateWayEntry";

  /// Delete function
  Future<DeleteGatewayRes> deleteFunction(
      DeleteGatewayReq req, String basicAuth) async {
    final response = await http.post(
      Uri.parse(deleteApi),
      headers: {
        'Authorization': basicAuth,
        'Content-Type': 'application/json',
      },
      body: jsonEncode(req.toJson()),
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body);

      if (data.containsKey("strInsert")) {
        final result = DeleteGatewayRes.fromJson(data);
        deleteList.clear();
        deleteList.add(result);
        return result;
      } else {
        throw Exception("Invalid response format: $data");
      }
    } else {
      throw Exception(
          "Failed to delete entry: ${response.statusCode} | ${response.body}");
    }
  }
}
  class logincontroller {
  Future<bool> login(loginmodel model) async {
    final url = Uri.parse(
        "https://www.ramartech.info/PBCAPI/Login/api/ValidateLoginCredential");

    try {
      final res = await http.post(
        url,
        headers: {
          'Authorization': basicAuth,
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          "UserName": model.username,
          "Password": model.password,
        }),
      );

      if (res.statusCode == 200) {
        Map<String, dynamic> jsonResponse = jsonDecode(res.body);
        final loginres = jsonResponse["ObjClsUserRegDetail"];

        if (loginres != null && loginres is List && loginres.isNotEmpty) {
          if (loginres[0]["Status"] == "True") {
            return true; 
          }
        }
        return false; 
      } else {
        return false; 
      }
    } catch (e) {
      print(" Login error: $e");
      return false;
    }
  }
}
class LogoutController{
  static List<LogoutResponse> LogoutList=[];
  final LogoutUrl="https://www.ramartech.info/PBCAPI/GateWayEntry/api/GetUserConfigDetail";
  Future<void> LogoutFunction(LogoutRequest LogReq,String basicAuth)async{
    final LogRes=await http.post(
      Uri.parse(LogoutUrl),
      headers: {
         'Authorization': basicAuth,
        'Content-Type': 'application/json',
      },
      body: jsonEncode(LogReq.toJson())
    );
    if(LogRes.statusCode==200){
      Map<String,dynamic> LogData=jsonDecode(LogRes.body);
      List<dynamic> Datas=LogData["ObjClsUserConfigDet"];
      LogoutList=Datas.map((e)=>LogoutResponse.fromJson(e)).toList();
    }
  }
}
class Dropdowncontroller{
  static List<DropdownRes> DropdownList=[];
  final DropApi="https://www.ramartech.info/PBCAPI/Login/api/Get_User_Office_Detail";
  Future<void> DropFunction(DropdownReq DropReq,String basicAuth)async{
    final DropResponse=await http.post(Uri.parse(DropApi),
    headers: {
      'Authorization': basicAuth,
      'Content-Type': 'application/json',
    },
    body: jsonEncode(DropReq.toJson())
    );
    try{
      if(DropResponse.statusCode==200){
        Map<String,dynamic> DropData=jsonDecode(DropResponse.body);
        List<dynamic> Droplist=DropData["ObjClsDrpOffice"];
        DropdownList=Droplist.map((e)=>DropdownRes.fromJson(e)).toList();
      }
      else{
        print("Logic error OR Type Error");
      }
    }
    catch(e){
      print("$e,Networkerror");
    }
  }
}
class MainPageController{
  static List<Menu> MenuList=[];
  static List<SubMenu> SubMenuList=[];
  final MainpageUrl="https://www.ramartech.info/PBCAPI/Login/api/GetMenu";
  Future<void> MainPageFunction(MainpageReq Mainreq,String basicAuth)async{
    final MainResponse=await http.post(Uri.parse(MainpageUrl),
    headers: {
      'Authorization': basicAuth,
      'Content-Type': 'application/json',
    },
    body: jsonEncode(Mainreq.toJson())
    );
    if(MainResponse.statusCode==200){
      //Menu
      Map<String,dynamic> Data=jsonDecode(MainResponse.body);
      List<dynamic> MenuDataList=Data["ObjClsGetMenu"];
      MenuList=MenuDataList.map((e)=>Menu.fromJson(e)).toList();
      List<dynamic> SubMenuDataList=Data["ObjClsGetSubMenu"];
      SubMenuList=SubMenuDataList.map((e)=>SubMenu.fromJson(e)).toList();
    }
  }
}
class vendorController{
  final String Apiurl="https://www.ramartech.info/PBCAPI/Master/api/VendorMaster";
  Future<dynamic> callVendorApi(VendorModel vendor)async{
    final response=await http.post(
      Uri.parse(Apiurl),
       headers: {
        'Authorization': basicAuth,
        'Content-Type': 'application/json',
      },
      body: jsonEncode(vendor.toJson()),
    );
    if(response.statusCode==200){
      var data= jsonDecode(response.body);
      return data;
    }
    else{
      throw Exception("API call failed: ${response.statusCode}");
    }
  }
  Future<dynamic> Addvendor(VendorModel vendor)async{
    vendor.mode="NEW";
    return callVendorApi(vendor);
  }
  Future<dynamic> UPVendor(VendorModel vendor)async{
    vendor.mode="UPDATE";
    return callVendorApi(vendor);
  }
   Future<dynamic> deleteVendor(String id, String user) async {
    VendorModel vendor = VendorModel(
      mode: "DELETE",
      vendorId: id,
      description: "",
      vendorName: "",
      vendorAddress1: "",
      vendorCity: "",
      vendorMobileNo: "",
      lastUpdateUserId: user,
    );
    return await callVendorApi(vendor);
  }

  Future<dynamic> getVendors({String id = "", required String user}) async {
    VendorModel vendor = VendorModel(
      mode: "SELECT",
      vendorId: id,
      description: "",
      vendorName: "",
      vendorAddress1: "",
      vendorCity: "",
      vendorMobileNo: "",
      lastUpdateUserId: user,
    );
    return await callVendorApi(vendor);
  }
}

class Principalcontroller{
  static List<PrincipalResponse> PrincipalTotal=[];
  final PrincipalApi="https://www.ramartech.info/PBCAPI/Master/api/MasterForHeader";
  Future<void> PrincipalFunction(PrincipalReq req,String basicAuth)async{
    final PrinciRes=await http.post(
      Uri.parse(
        PrincipalApi
      ),
       headers: {
        'Authorization': basicAuth,
        'Content-Type': 'application/json',
         },
      body: jsonEncode(req.toJson())
    );
    try{
      if(PrinciRes.statusCode==200){
       final Map<String,dynamic> Princiapaldata=jsonDecode(PrinciRes.body);
       final List<dynamic> DataList=Princiapaldata["ObjClsGetPrincipal"];
       PrincipalTotal=DataList.map((e)=>PrincipalResponse.fromJson(e)).toList();
      }
      else{
        throw Exception("Something is wrong");
      }
    }
    catch(e){
      throw Exception("$e API FAILED");
    }
  }
}
class Inwardcontroller{
 static List<Inwardofficeres> Inwardslist=[];
 final Inwardapi="https://www.ramartech.info/PBCAPI/Master/api/MasterForHeader";
 Future<void>Inwardfunction(Inwardofficereq req,String basicAuth)async{
  final Inwardresponse=await http.post(Uri.parse(Inwardapi),
  headers: 
      {
        'Authorization': basicAuth,
        'Content-Type': 'application/json',
       },
  body: jsonEncode(req.toJson())
  );
  try{
    if(Inwardresponse.statusCode==200){
      final Map<String, dynamic> Inwarddata=jsonDecode(Inwardresponse.body);
      final List<dynamic> datalist=Inwarddata["ObjClsGetOfficeType"];
      Inwardslist=datalist.map((e)=>Inwardofficeres.fromJson(e)).toList();
    }
    else{
      throw Exception("API RETURN STATUS${Inwardresponse.body}");
    }
  }
  catch(e){
    throw Exception("$e API FAILED");
  }
 }
}
class VendorControllerINW{
  static List<VendorMODEL> VendorsList=[];
  final String VendorUrl="https://www.ramartech.info/PBCAPI/Master/api/MasterForHeader";
  Future<void> VendorInward(VendorMODEL VendorINW , String basicAuth)async{
    final VendorResponse=await http.post(
      Uri.parse(VendorUrl),
         headers: {
        'Authorization': basicAuth,
        'Content-Type': 'application/json',
         },
        body : jsonEncode(VendorINW.toJson())
    );
    if(VendorResponse.statusCode==200){
      final Map<String, dynamic> ResponseVendorData=jsonDecode(VendorResponse.body);
      final List<dynamic> VENDORDATA=ResponseVendorData["ObjClsGetVendor"];
      VendorsList=VENDORDATA.map((e)=>VendorMODEL.fromJson(e)).toList();
    } 
    else{
      print("FAILED");
    }
  }
}
class PaginationController {
  static int TotalCount = 0;

  final PageUrl =
      "https://www.ramartech.info/PBCAPI/GateWayEntry/api/PendingGateWayWithPagination";

  Future<void> PageinationFun(PaginationReq Req, String basicAuth) async {
    try {
      final PageRes = await http.post(
        Uri.parse(PageUrl),
        headers: {
          'Authorization': basicAuth,
          'Content-Type': 'application/json',
        },
        body: jsonEncode(Req.toJson()),
      );

      if (PageRes.statusCode == 200) {
        Map<String, dynamic> PageData = jsonDecode(PageRes.body);
        List<dynamic> totalList = PageData["ObjClsTotalEntry"];
        if (totalList.isNotEmpty) {
          TotalCount = totalList[0]["total_count"] ?? 0;
        }
      } else {
        print("Error showing total count");
      }
    } catch (e) {
      print("$e ApiError");
    }
  }
}
class ProductController{
  static List<Productres> TotalList=[];
  final ProductUrl="https://www.ramartech.info/PBCAPI/Master/api/MasterForHeader";
  Future<void> ProductFunction(Productreq req,String basicAuth)async{
    final PReq=await http.post(Uri.parse(ProductUrl),
    headers: {
      'Authorization': basicAuth,
      'Content-Type': 'application/json',
    },
    body: jsonEncode(req.toJson())
    );
    try{
      if(PReq.statusCode==200){
        final Map<String,dynamic> ProductData=jsonDecode(PReq.body);
        List<dynamic> productList=ProductData["ObjClsProduct"];
        TotalList=productList.map((e)=>Productres.fromJson(e)).toList();
      }
      else{
        print("API ERROR");
      }
    }
    catch(e){
      print("NETWORK ERROR OR API ERROR");
    }
  }
}
class MaterialInwardController{
  static List<MaterialInwardResponse> MatTotalList=[];
  final MaterialUrl="https://www.ramartech.info/PBCAPI/Inward/api/MaterialInwardEntry";
  Future<void> MaterialInwardFun(MaterialReq matreq,String basicAuth)async{
    final InwardRes=await http.post(Uri.parse(MaterialUrl),
    headers: {
      'Authorization': basicAuth,
      'Content-Type': 'application/json',
    },
    body: jsonEncode(matreq.toJson())
    );
    try{
      if(InwardRes.statusCode==200){
        Map<String,dynamic> MaterialResData=jsonDecode(InwardRes.body);
        if(MaterialResData.containsKey("strInsert")){
          MatTotalList=[(MaterialInwardResponse.fromJson(MaterialResData))];
        }
        else{
          throw Exception("Invalide Response format $MaterialResData");
        }
      }
      else{
        throw Exception("Network problem : Statuscode ${InwardRes.statusCode}");
      }
    }
    catch(e){
      throw Exception("API failed $e");
    }
  }
}
class Stockcontroller{
  static List<Stockres> Stocklist=[];
  final Stockapi="https://www.ramartech.info/PBCAPI/Inward/api/PendingGateWayForInward";
  Future<void> Stockfunction(Stockreq req,String basicAuth)async{
    print(jsonEncode(req.toJson()));
    final Stockapiresponse=await http.post(Uri.parse(Stockapi),
    headers: {
      'Authorization': basicAuth,
      'Content-Type': 'application/json',
    },
    body: jsonEncode(req.toJson())
    );
    try{
      if(Stockapiresponse.statusCode==200){
        Map<String,dynamic> Stockdata=jsonDecode(Stockapiresponse.body);
        List<dynamic> Datalist=Stockdata['ObjClsGateWayEntry'];
        Stocklist=Datalist.map((e)=>Stockres.fromJson(e)).toList();
        print("LIST LENGTH: ${Stockcontroller.Stocklist.length}");

      }
      else{
        throw Exception("API RETURN STATUS ${Stockapiresponse.body}");
      }
    }
    catch(e){
      throw Exception("API FAILED $e");
    }
  } 
}
class Reportpagecontroller{
  static List<Reportres> Reptotallist=[];
  final api="https://www.ramartech.info/PBCAPI/Inward/api/GetInwardHeader";
  Future<void> Reportpagefun(Reportreq req,String basicAuth)async{
    final finalresponse=await http.post(
      Uri.parse(api),
      headers: {
        'Authorization':basicAuth,
        'Content-Type':'application/json'
      },
      body: jsonEncode(req.toJson())
    );
    try{
    if(finalresponse.statusCode==200){
      Map<String,dynamic> Reportdata=jsonDecode(finalresponse.body);
      List<dynamic> Reportlist=Reportdata["ObjClsMaterialInwardHeaderQry"];
      Reptotallist=Reportlist.map((e)=>Reportres.fromJson(e)).toList();
    }
    else{
      throw Exception("API STATUS RETURNS ${finalresponse.statusCode}");
    }
    }
    catch(e){
      throw Exception("API FAILED $e");
    }
  }
}
class Reporttotalcontroller {
  static int Totalcount = 0;
  final totalapi =
      "https://www.ramartech.info/PBCAPI/Inward/api/GetInwardHeader";

  Future<void> Reportfunction(
      Reporttotalreq req, String basicAuth) async {
    final totalresponse = await http.post(
      Uri.parse(totalapi),
      headers: {
        'Authorization': basicAuth,
        'Content-Type': 'application/json'
      },
      body: jsonEncode(req.toJson()),
    );

    try {
      if (totalresponse.statusCode == 200) {
        final Map<String, dynamic> totaldata =
            jsonDecode(totalresponse.body);

        final List<dynamic>? reportList =
            totaldata["ObjClsMatHeadTotalEntry"];
        if (reportList != null && reportList.isNotEmpty) {
          Totalcount =
              int.tryParse(reportList[0]["total_count"].toString()) ?? 0;
        } else {
          Totalcount = 0;
        }
      } else {
        throw Exception(
            "API STATUS RETURNS ${totalresponse.statusCode}");
      }
    } catch (e) {
      throw Exception("API FAILED $e");
    }
  }
}

class Reportdelcontroller{
  final api="https://www.ramartech.info/PBCAPI/Inward/api/MaterialInwardEntry";
  Future<void> Reportdelfunction(Reportdeletereq req,String basicAuth)async{
    final delresponse=await http.post(
      Uri.parse(
        api
      ),
      headers: {
        'Authorization': basicAuth,
        'Content-Type': 'application/json'
      },
      body: jsonEncode(req.toJson())
    );
    try{
      if(delresponse.statusCode==200){
        Map<String,dynamic> Deldata=jsonDecode(delresponse.body);
        if(Deldata.containsKey("strInsert")){
          return Deldata["strInsert"];
        }
        else{
          throw Exception("STATUS BODY : $delresponse");
        }
      }
    }
    catch(e){
      throw Exception("API FAILED");
    }
  }
}

class Materialpagecontroller{
  static List<Matdetailres> Mattotallist=[];
  final api="https://www.ramartech.info/PBCAPI/Inward/api/GetInwardHeader";
  Future<void> Materialpagefun(Matdetailreq req,String basicAuth)async{
    final finalresponse=await http.post(
      Uri.parse(api),
      headers: {
        'Authorization':basicAuth,
        'Content-Type':'application/json'
      },
      body: jsonEncode(req.toJson())
    );
    try{
    if(finalresponse.statusCode==200){
      Map<String,dynamic> Matdata=jsonDecode(finalresponse.body);
      List<dynamic> Matlist=Matdata["ObjClsMaterialInwardDetailQry"]??[];
      Mattotallist=Matlist.map((e)=>Matdetailres.fromJson(e)).toList();
    }
    else{
      throw Exception("API STATUS RETURNS ${finalresponse.statusCode}");
    }
    }
    catch(e){
      throw Exception("API FAILED $e");
    }
  }
}

class Materialtotalcontroller {
  static int Totalcount = 0;
  final totalapi =
      "https://www.ramartech.info/PBCAPI/Inward/api/GetInwardHeader";

  Future<void> Materialfunction(
      Materialtotalreq req, String basicAuth) async {
    final totalresponse = await http.post(
      Uri.parse(totalapi),
      headers: {
        'Authorization': basicAuth,
        'Content-Type': 'application/json'
      },
      body: jsonEncode(req.toJson()),
    );

    try {
      if (totalresponse.statusCode == 200) {
        final Map<String, dynamic> totaldata =
            jsonDecode(totalresponse.body);

        final List<dynamic>? reportList =
            totaldata["ObjClsMatHeadTotalEntry"];
        if (reportList != null && reportList.isNotEmpty) {
          Totalcount =
              int.tryParse(reportList[0]["total_count"].toString()) ?? 0;
        } else {
          Totalcount = 0;
        }
      } else {
        throw Exception(
            "API STATUS RETURNS ${totalresponse.statusCode}");
      }
    } catch (e) {
      throw Exception("API FAILED $e");
    }
  }
}
class Uomcontroller{
  static List<Uomres> Uomtotallist=[];
  final totalapi="https://www.ramartech.info/PBCAPI/Master/api/MasterForHeader";
  Future<void> Uomfunction(Uomreq req,String basicAuth)async{
    final response=await http.post(
      Uri.parse(totalapi),
      headers: 
      {
        'Authorization': basicAuth,
        'Content-Type': 'application/json'
      },
      body: jsonEncode(req.toJson())
    );
    try{
      if(response.statusCode==200){
        Map<String,dynamic> Uomdata=jsonDecode(response.body);
        List<dynamic> Uomlist=Uomdata["ObjClsUom"];
        Uomtotallist=Uomlist.map((e)=>Uomres.fromJson(e)).toList();
      }
      else{
        throw Exception("final response${response.statusCode}");
      }
    }
    catch(e){
      throw Exception("API FAILED $e");
    }
  }
}