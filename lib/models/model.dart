import 'package:flutter/material.dart';

class Page2Model{
  //request
  String ModeId;
  String UserId;
  //response
  String MaterialID;

  Page2Model({
    required this.ModeId,
    required this.UserId,
    required this.MaterialID
  });
  //Conert to json
  Map<String,dynamic>toJson(){
    return {
      "MODE":ModeId,
      "last_update_user_id":UserId
    };
  }
  //from json
  factory Page2Model.fromJson(Map<String,dynamic>json){
    return Page2Model
    (
      ModeId: "",
      UserId: "",
      MaterialID:json["material_class_id"]);
  }
}
class UomModel{
  //Request
  String UomMode;
  String UomModeMaterialClassId;
  String UomAdmin;
  //Response
  String UomId;
  //Constructor
  UomModel({
    required this.UomMode,
    required this.UomModeMaterialClassId,
    required this.UomAdmin,
   required this.UomId
  });
  //ToJson
  Map<String,dynamic> toJson(){
    return {
       "Mode": UomMode,
       "material_class_id":UomModeMaterialClassId,  
       "last_update_user_id": UomAdmin
     };
  }
  //FromJson
  factory UomModel.fromJson(Map<String,dynamic> json){
    return UomModel
    (
      UomMode: "",
      UomAdmin: "",
      UomModeMaterialClassId: "",
     UomId: json["uom_id"].toString()
     );
  }
}
class AllDetailsModel {
  String Mode;
  String Date;
  int Sno;
  String Things;
  double Qty;
  String UOM;
  String Remarks;
  String DetailsUserId;

  AllDetailsModel({
    required this.Mode,
    required this.Date,
    required this.Sno,
    required this.Things,
    required this.Qty,
    required this.UOM,
    required this.Remarks,
    required this.DetailsUserId,
  });

  Map<String, dynamic> toJson() {
    return {
      "Mode":Mode,
      "received_date": Date,
      "sno": Sno,
      "material_class_id": Things,
      "qty": Qty,
      "uom_id": UOM,
      "remarks": Remarks,
      "last_update_user_id": DetailsUserId
    };
  }
}

class AllDetailsResponse {
  String STRINSERT;
  AllDetailsResponse({required this.STRINSERT});

  factory AllDetailsResponse.fromJson(Map<String, dynamic> json) {
    return AllDetailsResponse(
      STRINSERT: json["strInsert"] ?? "",
    );
  }
}

class DateGetModel{
  String GateMode;
  String FromDate;
  String ToDate;
  String GateId;
  String PageSize;
  String PageNumber;
  //Req
  DateGetModel({
    required this.GateMode,
    required this.FromDate,
    required this.ToDate,
    required this.GateId,
    required this.PageSize,
    required this.PageNumber
  });
  Map<String,dynamic>toJson(){
    return{
       "Mode":"GET GATEWAY ENTRY WITH PAGINATION",
       "from_date": FromDate,
       "to_date":ToDate,
       "last_update_user_id":GateId,
       "page_size":PageSize,
       "page_number":PageNumber
};
    }
}
class DateGetres{
  //response
  String ID;
  String GateDate;
  int GateSno;
  String GateMatid;
  double GateQty;
  String GateUom;
  String GateRemarks;
  String LastUpdateDate;
  String GatewaylastEntryId;

  DateGetres({
    required this.ID,
    required this.GateDate,
    required this.GateSno,
    required this.GateMatid,
    required this.GateQty,
    required this.GateUom,
    required this.GateRemarks,
    required this.LastUpdateDate,
    required this.GatewaylastEntryId
  });
  factory DateGetres.fromJson(Map<String,dynamic>json){
    return DateGetres
    (
     ID: json["gateway_entry_id"],
     GateDate: json["received_date"],
     GateSno: json["sno"],
     GateMatid: json["material_class_id"],
     GateQty: json["qty"], 
     GateUom: json["uom_id"],
     GateRemarks:json["remarks"],
     LastUpdateDate: json["last_update"],
     GatewaylastEntryId: json["last_update_user_id"]

     );
  }
}


class DeleteGatewayReq{
  //Request
  String DelMode;
  String DelGateId;
  String DelUserId;
  DeleteGatewayReq({
    required this.DelMode,
    required this.DelGateId,
    required this.DelUserId
  });
  Map<String,dynamic> toJson(){
    return {
    "Mode":DelMode,
    "gateway_entry_id":DelGateId,
    "last_update_user_id": DelUserId
    };
  }
}

class DeleteGatewayRes{
  //Response
  String DelSTRINSERT;
  DeleteGatewayRes({
    required this.DelSTRINSERT
  });
  //from json
  factory DeleteGatewayRes.fromJson(Map<String,dynamic>json){
    return DeleteGatewayRes(
      DelSTRINSERT: json["strInsert"]
    );
  }
}
class loginmodel{
  String username;
  String password;

  loginmodel({required this.username,required this.password});

  //convert data to json
  Map<String ,dynamic> toJson(){
    return {
      username:"username",
      password:"password"
    };
  }
}
class LogoutRequest{
  //Request
  String LogoutMode;
  String LogoutOffice;
  String LogoutUserId;
  LogoutRequest({
    required this.LogoutMode,
    required this.LogoutOffice,
    required this.LogoutUserId
  });
  //ToJson
  Map<String,dynamic>toJson(){
    return {
       "Mode":LogoutMode,
       "office_id":LogoutOffice,
       "last_update_user_id":LogoutUserId
    };
  }
}
class LogoutResponse{
  //Response
  String LogResUserId;
  String LogResOffice;
  String UserConfigType;
  String UserConfigValue;
  LogoutResponse({
    required this.LogResUserId,
    required this.LogResOffice,
    required this.UserConfigType,
    required this.UserConfigValue
  });
  factory LogoutResponse.fromJson(Map<String,dynamic>json){
    return LogoutResponse
    (
      LogResUserId: json["user_id"],
      LogResOffice: json["office_id"], 
      UserConfigType: json["user_config_type"], 
      UserConfigValue:json["user_config_value"]);
  }
}
class DropdownReq{
  //Request
  String DropdownUser;
  String DropdownOfficeId;
DropdownReq({
  required this.DropdownUser,
  required this.DropdownOfficeId
});
//tojson
Map<String,dynamic>toJson(){
  return {
     "UserName":DropdownUser,
     "OfficeId":DropdownOfficeId 
  };
}
}
class DropdownRes{
//Response
String ResDropId;
DropdownRes({
  required this.ResDropId
});
factory DropdownRes.fromJson(Map<String,dynamic>json){
  return DropdownRes
  (
    ResDropId: json["office_id"]
  );
}
}
class MainpageReq{
  //Request
  String MainUSer;
  String MainOfficeid;
  MainpageReq({
    required this.MainUSer,
    required this.MainOfficeid
  });
  //Tojson
  Map<String,dynamic> toJson(){
    return {
      "UserName":MainUSer,
     "OfficeId":MainOfficeid
    };
  }
}
class MainpageRes{
  //Response
  List<Menu> ObjClsMenu;
  List<SubMenu> ObjClsSubMenu;
  MainpageRes({
    required this.ObjClsMenu,
    required this.ObjClsSubMenu
  });
factory MainpageRes.fromJson(Map<String,dynamic>json){
  return MainpageRes
  (
       ObjClsMenu: json["ObjClsGetMenu"] ,
      ObjClsSubMenu:json["ObjClsGetSubMenu"] 
       
    );
}
}
class Menu{
  String MenuGroupId;
  String MenuCount;
  Menu({
    required this.MenuGroupId,
    required this.MenuCount
  });
  factory Menu.fromJson(Map<String,dynamic>json){
    return Menu(
      MenuGroupId: json["menu_group_id"],
       MenuCount: json["Menu_Count"]
       );
  }
}
class SubMenu{
  String MenuId;
  String PageLink;
  String MenuGroupId;
  String MainUserId;
  SubMenu({
    required this.MenuId,
    required this.PageLink,
    required this.MenuGroupId,
    required this.MainUserId
  });
  factory SubMenu.fromJson(Map<String,dynamic>json){
    return SubMenu
    (
      MenuId: json["menu_id"], 
      PageLink: json["page_link"], 
      MenuGroupId: json["menu_group_id"], 
      MainUserId: json["user_id"]
      );
  }
}
class VendorModel {
  String mode;
  String vendorId;
  String description;
  String vendorName;
  String vendorAddress1;
  String vendorAddress2;
  String vendorCity;
  String vendorOfficeNo;
  String vendorMobileNo;
  String vendorGstNo;
  String vendorPanNo;
  String vendorEmailId;
  String lastUpdateUserId;

  VendorModel({
  required this.mode,
  required this.vendorId,
  required this.description,
  required this.vendorName,
  required this.vendorAddress1,
  this.vendorAddress2 = "",
  required this.vendorCity,
  this.vendorOfficeNo = "",
  required this.vendorMobileNo,
  this.vendorGstNo = "",
  this.vendorPanNo = "",
  this.vendorEmailId = "",
  required this.lastUpdateUserId,
});


  Map<String, dynamic> toJson() {
    return {
      "Mode": mode,
      "vendor_id": vendorId,
      "description": description,
      "vendor_name": vendorName,
      "vendor_address1": vendorAddress1,
      "vendor_address2": vendorAddress2,
      "vendor_city": vendorCity,
      "vendor_office_no": vendorOfficeNo,
      "vendor_mobile_no": vendorMobileNo,
      "vendor_gst_no": vendorGstNo,
      "vendor_pan_no": vendorPanNo,
      "vendor_email_id": vendorEmailId,
      "last_update_user_id": lastUpdateUserId,
    };
  }
}

class InwardRow{
  String SNO;
  String Product;
  String Description;
  String Qty;
  String Uom;
  String DocDate;
  String RecDate;
InwardRow({
  required this.SNO,
  required this.Product,
  required this.Description,
  required this.Qty,
  required this.Uom,
  required this.DocDate,
  required this.RecDate,
});
Map<String ,dynamic> toJson(){
  return {
    "SNO":SNO,
    "Product":Product,
    "Description":Description,
    "Qty":Qty,
    "Uom":Uom,
   "DocDate" :DocDate,
   "RecDate":RecDate
  };
}
  factory InwardRow.fromJson(Map<String, dynamic> json){
    return InwardRow
    (SNO: json["SNO"],
     Product:json["Product"], 
     Description:json["Description"], 
     Qty:json["Qty"], 
     Uom: json["Uom"],
     DocDate: json["DocDate"],
     RecDate: json["RecDate"]);
  }
}

class VendorMODEL{
  //request
  String VendorMode;
  String UserId;
  //response
  String? VendorID;
  VendorMODEL(
    {
      required this.VendorMode,
      required this.UserId,
      this.VendorID
    }
  );
  Map<String,dynamic> toJson(){
    return
      {
      "Mode": VendorMode,
      "last_update_user_id": UserId
   };
  }
  factory VendorMODEL.fromJson(Map<String,dynamic>json){
    return VendorMODEL(
         VendorMode: "",
         UserId:"",
         VendorID: json["vendor_id"]);
  }
}
class PaginationReq{
  String PageGateMode;
  String PageFromDate;
  String PageToDate;
  String PageGateId;
  String PPageSize;
  String PPageNumber;

  PaginationReq({
    required this.PageGateMode,
    required this.PageFromDate,
    required this.PageToDate,
    required this.PageGateId,
    required this.PPageSize,
    required this.PPageNumber
  });
  Map<String,dynamic>toJson(){
        return{
         "Mode":PageGateMode,
         "from_date": PageFromDate,
         "to_date":PageToDate,
         "last_update_user_id":PageGateId,
         "page_size":PPageSize,
         "page_number":PPageNumber
    };
  }
}

class PaginationRes{
  int PageTotalCount;
  PaginationRes({
    required this.PageTotalCount
  });
  factory PaginationRes.fromJson(Map<String,dynamic>json){
    return PaginationRes
    (
      PageTotalCount: json["total_count"]
      );
  }
}
class Productreq{
  String ProductMode;
  String ProductMatericalClassId;
  String ProductUserId;
  
  Productreq({
    required this.ProductMode,
    required this.ProductMatericalClassId,
    required this.ProductUserId
  });
  //Request
  Map<String,dynamic>toJson(){
    return {
      "Mode":ProductMode,
      "material_class_id":ProductMatericalClassId,
      "last_update_user_id":"Admin"
    };
  }
}
class Productres{
  String ProductMaterialId;
  Productres({
    required this.ProductMaterialId
  });
  //Response
  factory Productres.fromJson(Map<String,dynamic>json){
    return Productres
    (
      ProductMaterialId:json["material_id"]
      );
  }
}
class MatInwardreq{
  String MatInwMode;
  String MatInwUserId;
  String MatInwOfficeId;
  MatInwardreq({
    required this.MatInwMode,
    required this.MatInwUserId,
    required this.MatInwOfficeId
  });
  //REQ
  Map<String,dynamic>toJson(){
    return {
      "Mode": MatInwMode,
      "UserId": MatInwUserId,
      "OfficeId": MatInwOfficeId,
    };
  }
}
class MatInwardres{
     String MatInwardId;
     String InwPriId;
     String InwOfficeId;
     String InwVendorId;
     String InwBillno;
     String InwInvoice;
     String InwDocDate;
     String InwRecDate;
     String InwCheckedBy;
     String InwRemarks;
     String InwGateWayId;

     MatInwardres({
      required this.MatInwardId,
      required this.InwPriId,
      required this.InwOfficeId,
      required this.InwVendorId,
      required this.InwBillno,
      required this.InwInvoice,
      required this.InwDocDate,
      required this.InwRecDate,
      required this.InwCheckedBy,
      required this.InwRemarks,
      required this.InwGateWayId
     });
     factory MatInwardres.fromJson(Map<String,dynamic>json){
      return MatInwardres
      (
        MatInwardId:json["material_inward_id"], 
        InwPriId:json["principal_id"],
         InwOfficeId:json["inward_office_id"], 
         InwVendorId:json["vendor_id"], 
         InwBillno:json["material_bill_no"], 
         InwInvoice:json["invoice_ref"], 
         InwDocDate:json["document_date"], 
         InwRecDate:json["received_date"], 
         InwCheckedBy:json["checked_by"], 
         InwRemarks:json["remarks"], 
         InwGateWayId:json["gateway_entry_id"]
         );
     }
}