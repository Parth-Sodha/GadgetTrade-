import 'dart:convert';

CompanyResponse companyResponseFromJson(String str) => CompanyResponse.fromJson(json.decode(str));

String companyResponseToJson(CompanyResponse data) => json.encode(data.toJson());

class CompanyResponse {
  bool? status;
  String? message;
  List<CompanyList>? companyList;

  CompanyResponse({
    this.status,
    this.message,
    this.companyList,
  });

  factory CompanyResponse.fromJson(Map<String, dynamic> json) => CompanyResponse(
        status: json["status"] ?? false,
        message: json["message"] ?? "",
        companyList: json["company_list"] == null ? [] : List<CompanyList>.from(json["company_list"]!.map((x) => CompanyList.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "company_list": companyList == null ? [] : List<dynamic>.from(companyList!.map((x) => x.toJson())),
      };
}

class CompanyList {
  int? id;
  String? companyName;
  int? status;
  DateTime? createdDate;
  List<Companymodel>? companymodel;

  CompanyList({
    this.id,
    this.companyName,
    this.status,
    this.createdDate,
    this.companymodel,
  });

  factory CompanyList.fromJson(Map<String, dynamic> json) => CompanyList(
        id: json["id"] ?? 0,
        companyName: json["company_name"] ?? "",
        status: json["status"] ?? 0,
        createdDate: json["created_date"] == null ? null : DateTime.parse(json["created_date"]),
        companymodel: json["companymodel"] == null ? [] : List<Companymodel>.from(json["companymodel"]!.map((x) => Companymodel.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "company_name": companyName,
        "status": status,
        "created_date": createdDate,
        "companymodel": companymodel == null ? [] : List<dynamic>.from(companymodel!.map((x) => x.toJson())),
      };
}

class Companymodel {
  int? id;
  int? companyId;
  String? modelName;
  int? status;
  DateTime? createdDate;

  Companymodel({
    this.id,
    this.companyId,
    this.modelName,
    this.status,
    this.createdDate,
  });

  factory Companymodel.fromJson(Map<String, dynamic> json) => Companymodel(
        id: json["id"] ?? 0,
        companyId: json["company_id"] ?? 0,
        modelName: json["model_name"] ?? "",
        status: json["status"] ?? 0,
        createdDate: json["created_date"] == null ? null : DateTime.parse(json["created_date"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "company_id": companyId,
        "model_name": modelName,
        "status": status,
        "created_date": createdDate,
      };
}
