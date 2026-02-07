import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:pbc_rtnm/models/model.dart';

class MaterialReq{
  String MatMode;
  String MatUserId;
  String MatOfficeId;
  String DelMatid;
  List<MaterialInwardHeader> objclassmaterialinwardheader;
  List<MaterialInwardDetail> objclassmaterialinwarddetail;
  List<MaterialInwardTagNo> objclassmaterialinwardtagdetail;
  MaterialReq({
    required this.MatMode,
    required this.MatUserId,
    required this.MatOfficeId,
    required this.DelMatid,
    required this.objclassmaterialinwardheader,
    required this.objclassmaterialinwarddetail,
    required this.objclassmaterialinwardtagdetail
  });
  Map<String,dynamic>toJson(){
    print(MatMode);
    print(objclassmaterialinwardheader.map((e)=>e.toJson()).toList());
    print(objclassmaterialinwarddetail.map((e)=>e.toJson()).toList());
    print(objclassmaterialinwardtagdetail.map((e)=>e.toJson()).toList());
    return{
       "Mode": MatMode,
       "UserId": MatUserId,
       "OfficeId": MatOfficeId,
       "DelMatInwId":DelMatid,
       "ObjClsMaterialInwardHeaderCmd":objclassmaterialinwardheader.map((e)=>e.toJson()).toList(),
       "ObjClsMaterialInwardDetailCmd":objclassmaterialinwarddetail.map((e)=>e.toJson()).toList(),
       "ObjClsMaterialInwardTagDetailCmd":objclassmaterialinwardtagdetail.map((e)=>e.toJson()).toList(),
    };
  }
}
class MaterialInwardHeader{
  String MatInwardIDHeader;
  String PrincipalId;
  String InwardOfficeId;
  String VendorId;
  String MaterialBillNo;
  String InvoidRef;
  String DocumentDate;
  String ReceivedDate;
  String CheckedBy;
  String HeaderRemarks;
  String HeaderGatewayEntryid;
  MaterialInwardHeader({
    required this.MatInwardIDHeader,
    required this.PrincipalId,
    required this.InwardOfficeId,
    required this.VendorId,
    required this.MaterialBillNo,
    required this.InvoidRef,
    required this.DocumentDate,
    required this.ReceivedDate,
    required this.CheckedBy,
    required this.HeaderRemarks,
    required this.HeaderGatewayEntryid
  });
  Map<String,dynamic>toJson(){
    return {
      "material_inward_id":MatInwardIDHeader,
      "principal_id":PrincipalId,
      "inward_office_id":InwardOfficeId,
      "vendor_id":VendorId,
      "material_bill_no":MaterialBillNo,
      "invoice_ref":InvoidRef,
      "document_date":DocumentDate,
      "received_date":ReceivedDate,
      "checked_by":CheckedBy,
      "remarks":HeaderRemarks,
      "gateway_entry_id":HeaderGatewayEntryid
    };
  }
}
class MaterialInwardDetail{
  String MatInwardIDDetail;
  String DetailSno;
  String DetailMaterialId;
  String DetailDescription;
  String DetailUomId;
  String DetailQty;
  MaterialInwardDetail({
    required this.MatInwardIDDetail,
    required this.DetailSno,
    required this.DetailMaterialId,
    required this.DetailDescription,
    required this.DetailUomId,
    required this.DetailQty
  });
  Map<String,dynamic>toJson(){
    return {
      "material_inward_id": MatInwardIDDetail,
      "sno": DetailSno,
      "material_id": DetailMaterialId,
      "description": DetailDescription,
      "uom_id": DetailUomId,
      "qty": DetailQty
    };
  }
}
class MaterialInwardTagNo{
  String TagNoMaterialID;
  String MaterialDetailSno;
  String DetailMatSno;
  String DetailTagNo;
  String DetailQty;
  MaterialInwardTagNo({
    required this.TagNoMaterialID,
    required this.MaterialDetailSno,
    required this.DetailMatSno,
    required this.DetailTagNo,
    required this.DetailQty
  });
  Map<String,dynamic>toJson(){
    return {
      "material_inward_id": TagNoMaterialID,
      "material_detail_sno": MaterialDetailSno,
      "sno": DetailMatSno,
      "tag_no": DetailTagNo,
      "line_qty": DetailQty     
    };
  }
}
class MaterialInwardResponse{
  String MatSTRInsert;
  MaterialInwardResponse(
    {
      required this.MatSTRInsert
    }
  );
  factory MaterialInwardResponse.fromJson(Map<String,dynamic>json){
    return MaterialInwardResponse
    (
      MatSTRInsert: json["strInsert"]
    );
  }
}

class PrincipalReq{
  String PrincipalModel;
  String PrincipalLastUpdateUser;
  PrincipalReq({
    required this.PrincipalModel,
    required this.PrincipalLastUpdateUser
  });
  //Req
  Map<String,dynamic>toJson(){
    return {
      "Mode": PrincipalModel,
      "last_update_user_id": PrincipalLastUpdateUser 
    };
  }
}
class PrincipalResponse{
  String PrincipalId;
  PrincipalResponse({
    required this.PrincipalId
  });
  factory PrincipalResponse.fromJson(Map<String,dynamic>json){
    return PrincipalResponse
    (
      PrincipalId: json["principal_Id"]
      );
  }
}
class Inwardofficereq{
  String InwardMode;
  String InwardLastUpdate;
  Inwardofficereq({
    required this.InwardMode,
    required this.InwardLastUpdate
  });
  Map<String,dynamic>toJson(){
    print(InwardMode);
    print(InwardLastUpdate);
    return
    {
     "Mode": InwardMode,
     "last_update_user_id": InwardLastUpdate
   };
  }
}
class Inwardofficeres{
  String Officetypeid;
  Inwardofficeres({
    required this.Officetypeid
  });
  factory Inwardofficeres.fromJson(Map<String, dynamic>json){
    return Inwardofficeres
    (
      Officetypeid: json["office_type_id"]
    );
  }
}
class Stockreq{
  String Stockmode;
  String Stockfromdate;
  String Stocktodate;
  
  Stockreq({
    required this.Stockmode,
    required this.Stockfromdate,
    required this.Stocktodate
  });
  Map<String,dynamic>toJson(){
    print(Stockmode);
    print(Stockfromdate);
    print(Stocktodate);
    return{
        "Mode": Stockmode,
        "from_date": Stockfromdate,
        "to_date": Stocktodate,
       };
     }
   }
 class Stockres{
    String Stockgateway;
    int Stocksno;
    String Stockrecdate;
    String Stockthings;
    double Stockqty;
    String Stockremarks;
    String Stocklastupdate;
    Stockres({
      required this.Stockgateway,
      required this.Stocksno,
      required this.Stockrecdate,
      required this.Stockthings,
      required this.Stockqty,
      required this.Stockremarks,
      required this.Stocklastupdate
    });
    factory Stockres.fromJson(Map<String, dynamic>json){
      String recdate=json["received_date"];
      String recdateonly=recdate.split("T").first;
      return Stockres
      (
        Stockgateway: json["gateway_entry_id"],
        Stocksno: json["sno"]??0,
        Stockrecdate:recdateonly,
        Stockthings: json["material_class_id"], 
        Stockqty: (json["qty"]??0).toDouble(), 
        Stockremarks: json["remarks"],
        Stocklastupdate: json["last_update_user_id"]
        );
    }
 }   
class Reportreq{
  String Reportmode;
  String Reportuserid;
  String ReportOfficeid;
  String Reportdocdate;
  String Reportfromdate;
  String Reporttodate;
  String Reportpagesize;
  String Reportpagenumber;
  String Reportlastudateuser;
  
  Reportreq({
    required this.Reportmode,
    required this.Reportuserid,
    required this.ReportOfficeid,
    required this.Reportdocdate,
    required this.Reportfromdate,
    required this.Reporttodate,
    required this.Reportpagesize,
    required this.Reportpagenumber,
    required this.Reportlastudateuser
  });
  Map<String,dynamic>toJson(){
    return{
      "Mode": "GET_MATERIAL_IN_HEAD_PAGINATION",
      "UserId": Reportuserid,
      "OfficeId": ReportOfficeid,
      "document_date": Reportdocdate,
      "from_date": Reportfromdate,
      "to_date": Reporttodate,
      "page_size": Reportpagesize,
      "page_number": Reportpagenumber,
      "last_update_user_id": Reportlastudateuser
    };
  }
}
class Reportres{
  String ReportMatinwid;
  String Reportprincipal;
  String ReportInwoffid;
  String Reportvendorid;
  String Reportmaterialbillno;
  String Reportinvref;
  String Reportresdocdate;
  String Reportresrecdate;
  String Reportcheck;
  String Reportremarks;
  String Reportgatewayid;

  Reportres({
    required this.ReportMatinwid,
    required this.Reportprincipal,
    required this.ReportInwoffid,
    required this.Reportvendorid,
    required this.Reportmaterialbillno,
    required this.Reportinvref,
    required this.Reportresdocdate,
    required this.Reportresrecdate,
    required this.Reportcheck,
    required this.Reportremarks,
    required this.Reportgatewayid
  });
  factory Reportres.fromJson(Map<String,dynamic>json){
    return Reportres
    (
      ReportMatinwid: json["material_inward_id"],
      Reportprincipal: json["principal_id"], 
      ReportInwoffid: json["inward_office_id"], 
      Reportvendorid: json["vendor_id"], 
      Reportmaterialbillno: json["material_bill_no"], 
      Reportinvref: json["invoice_ref"], 
      Reportresdocdate: json["document_date"], 
      Reportresrecdate: json[ "received_date"], 
      Reportcheck: json["checked_by"], 
      Reportremarks: json["remarks"], 
      Reportgatewayid: json["gateway_entry_id"]
      );
  }
}
class Reporttotalreq{
  String Reporttotalmode;
  String Reporttotaluserid;
  String ReporttotalOfficeid;
  String Reporttotaldocdate;
  String Reporttotalfromdate;
  String Reporttotaltodate;
  String Reporttotalpagesize;
  String Reporttotalpagenumber;
  String Reporttotallastudateuser;

  Reporttotalreq({
    required this.Reporttotalmode,
    required this.Reporttotaluserid,
    required this.ReporttotalOfficeid,
    required this.Reporttotaldocdate,
    required this.Reporttotalfromdate,
    required this.Reporttotaltodate,
    required this.Reporttotalpagesize,
    required this.Reporttotalpagenumber,
    required this.Reporttotallastudateuser
  });
  Map<String,dynamic>toJson(){
    return {
      "Mode":  "GET_MAT_HEAD_TOTAL",
      "UserId": Reporttotaluserid,
      "OfficeId": ReporttotalOfficeid,
      "document_date": Reporttotaldocdate,
      "from_date": Reporttotalfromdate,
      "to_date": Reporttotaltodate,
      "page_size": Reporttotalpagesize,
      "page_number": Reporttotalpagenumber,
      "last_update_user_id": Reporttotallastudateuser
    };
  }
}
class Reporttotalres{
  String Reporttotalcount;
  Reporttotalres({
    required this.Reporttotalcount
  });
  factory Reporttotalres.fromJson(Map<String,dynamic>json){
    return Reporttotalres
    (
      Reporttotalcount: json["total_count"]
    );
  }
}

class Reportdeletereq{
  String Deletemode;
  String DeleteUser;
  String DelOfficeid;
  String Delmatinwid;

  Reportdeletereq({
    required this.Deletemode,
    required this.DeleteUser,
    required this.DelOfficeid,
    required this.Delmatinwid
  });
  Map<String,dynamic>toJson(){
    return {
      "Mode": Deletemode,
      "UserId": DeleteUser,
      "OfficeId": DelOfficeid,
      "DelMatInwId":Delmatinwid
    };
  }
}

class Reportdeleteres{
  String DelStrinsert;
  Reportdeleteres({
    required this.DelStrinsert
  });
  factory Reportdeleteres.fromJson(Map<String,dynamic>json){
    return Reportdeleteres
    (
      DelStrinsert: json["strInsert"]
      );
  }
}

class Matdetailreq{
  String Matemode;
  String Matuserid;
  String Matofficid;
  String Matdocdate;
  String Matfromdate;
  String Mattodate;
  String Matpagesize;
  String Matpageno;
  String Matuserids;

  Matdetailreq({
    required this.Matemode,
    required this.Matuserid,
    required this.Matofficid,
    required this.Matdocdate,
    required this.Matfromdate,
    required this.Mattodate,
    required this.Matpagesize,
    required this.Matpageno,
    required this.Matuserids
  });
  Map<String,dynamic>toJson(){
    return {
      "Mode": Matemode,
      "UserId": Matuserid,
      "OfficeId": Matofficid,
      "document_date":Matdocdate,
      "from_date": Matfromdate,
      "to_date": Mattodate,
      "page_size": Matpagesize,
      "page_number": Matpageno,
      "last_update_user_id": Matuserids
   };
    }
}
class Matdetailres {
  String? Matmaterialinwid;
  String? Matvendorid;
  String? Matbillno;
  String? Matinvoice;
  String? Matdocment;
  String? Matreceived;
  String? MatMaterialid;
  String? Matuomid;
  String? Mattagno;
  String? Mattagty;

  Matdetailres({
    this.Matmaterialinwid,
    this.Matvendorid,
    this.Matbillno,
    this.Matinvoice,
    this.Matdocment,
    this.Matreceived,
    this.Matuomid,
    this.Mattagno,
    this.MatMaterialid,
    this.Mattagty,
  });

  factory Matdetailres.fromJson(Map<String, dynamic> json) {
    return Matdetailres(
      Matmaterialinwid: json["material_inward_id"]?.toString(),
      Matvendorid: json["vendor_id"]?.toString(),
      Matbillno: json["material_bill_no"]?.toString(),
      Matinvoice: json["invoice_ref"]?.toString(),
      Matdocment: json["document_date"]?.toString(),
      Matreceived: json["received_date"]?.toString(),
      Matuomid: json["uom_id"]?.toString(),
      Mattagno: json["tag_no"]?.toString(),
      MatMaterialid: json["material_id"]?.toString(),
      Mattagty: json["tag_qty"]?.toString(),
    );
  }
}

class Materialtotalreq{
  String Mattotalmode;
  String Mattotaluserid;
  String MattotalOfficeid;
  String Mattotaldocdate;
  String Mattotalfromdate;
  String Mattotaltodate;
  String Mattotalpagesize;
  String Mattotalpagenumber;
  String Mattotallastudateuser;

  Materialtotalreq({
    required this.Mattotalmode,
    required this.Mattotaluserid,
    required this.MattotalOfficeid,
    required this.Mattotaldocdate,
    required this.Mattotalfromdate,
    required this.Mattotaltodate,
    required this.Mattotalpagesize,
    required this.Mattotalpagenumber,
    required this.Mattotallastudateuser
  });
  Map<String,dynamic>toJson(){
    return {
      "Mode":  "GET_MAT_HEAD_TOTAL",
      "UserId": Mattotaluserid,
      "OfficeId": MattotalOfficeid,
      "document_date": Mattotaldocdate,
      "from_date": Mattotalfromdate,
      "to_date": Mattotaltodate,
      "page_size": Mattotalpagesize,
      "page_number": Mattotalpagenumber,
      "last_update_user_id": Mattotallastudateuser
    };
  }
}
class Materialtotalres{
  String Mattotalcount;
  Materialtotalres({
    required this.Mattotalcount
  });
  factory Materialtotalres.fromJson(Map<String,dynamic>json){
    return Materialtotalres
    (
      Mattotalcount: json["total_count"]
    );
  }
}

class Uomreq{
  String UomMode;
  String Uommaterialid;
  String Uomlastupdate;
  Uomreq({
    required this.UomMode,
    required this.Uommaterialid,
    required this.Uomlastupdate
  });
  Map<String,dynamic>toJson(){
    return {
        "Mode": UomMode,
        "material_id":Uommaterialid, 
        "last_update_user_id": Uomlastupdate
    };
  }
}
class Uomres{
  String Uomid;
  String Description;
  Uomres({
    required this.Uomid,
    required this.Description
  });
  factory Uomres.fromJson(Map<String,dynamic>json){
    return Uomres
    (
      Uomid: json["uom_id"],
      Description: json[ "description"]
    );
  }
}