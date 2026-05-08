
import 'dart:convert';

ProductData productDataFromJson(String str) => ProductData.fromJson(json.decode(str));

String productDataToJson(ProductData data) => json.encode(data.toJson());

class ProductData {
  int? id;
  int? companyId;
  int? catId;
  int? modelId;
  String? productName;
  String? productCode;
  List<AdditionalInfo>? additionalInfo;
  String? landingPrice;
  String? mopPrice;
  int? isAccessories;
  String? discount;
  int? isOld;
  String? description;
  String? productType;
  int? status;
  DateTime? createdDate;
  String? categoryName;
  String? companyModel;
  String? company;
  List<Attachment>? attachments;
  int? shopId;
  String? shopName;
  String? shopLogo;
  String? shopAddress;

  ProductData({
    this.id,
    this.companyId,
    this.catId,
    this.modelId,
    this.productName,
    this.productCode,
    this.additionalInfo,
    this.landingPrice,
    this.mopPrice,
    this.isAccessories,
    this.discount,
    this.isOld,
    this.description,
    this.productType,
    this.status,
    this.createdDate,
    this.categoryName,
    this.companyModel,
    this.company,
    this.attachments,
    this.shopId,
    this.shopName,
    this.shopLogo,
    this.shopAddress,
  });

  factory ProductData.fromJson(Map<String, dynamic> json) => ProductData(
    id: json["id"],
    companyId: json["company_id"],
    catId: json["cat_id"],
    modelId: json["model_id"],
    productName: json["product_name"],
    productCode: json["product_code"],
    additionalInfo: json["additional_info"] == null ? [] : List<AdditionalInfo>.from(json["additional_info"]!.map((x) => AdditionalInfo.fromJson(x))),
    landingPrice: json["landing_price"],
    mopPrice: json["mop_price"],
    isAccessories: json["is_accessories"],
    discount: json["discount"],
    isOld: json["is_old"],
    description: json["description"],
    productType: json["product_type"],
    status: json["status"],
    createdDate: json["created_date"] == null ? null : DateTime.parse(json["created_date"]),
    categoryName: json["category_name"],
    companyModel: json["company_model"],
    company: json["company"],
    attachments: json["attachments"] == null ? [] : List<Attachment>.from(json["attachments"]!.map((x) => Attachment.fromJson(x))),
    shopId: json["shop_id"],
    shopName: json["shop_name"],
    shopLogo: json["shop_logo"],
    shopAddress: json["shop_address"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "company_id": companyId,
    "cat_id": catId,
    "model_id": modelId,
    "product_name": productName,
    "product_code": productCode,
    "additional_info": additionalInfo == null ? [] : List<dynamic>.from(additionalInfo!.map((x) => x.toJson())),
    "landing_price": landingPrice,
    "mop_price": mopPrice,
    "is_accessories": isAccessories,
    "discount": discount,
    "is_old": isOld,
    "description": description,
    "product_type": productType,
    "status": status,
    "created_date": createdDate?.toIso8601String(),
    "category_name": categoryName,
    "company_model": companyModel,
    "company": company,
    "attachments": attachments == null ? [] : List<dynamic>.from(attachments!.map((x) => x.toJson())),
    "shop_id": shopId,
    "shop_name": shopName,
    "shop_logo": shopLogo,
    "shop_address": shopAddress,
  };
}

class AdditionalInfo {
  String? key;
  String? value;

  AdditionalInfo({
    this.key,
    this.value,
  });

  factory AdditionalInfo.fromJson(Map<String, dynamic> json) => AdditionalInfo(
    key: json["key"],
    value: json["value"],
  );

  Map<String, dynamic> toJson() => {
    "key": key,
    "value": value,
  };
}

class Attachment {
  int? id;
  int? productId;
  String? image;
  int? status;
  DateTime? createdAt;
  dynamic updatedAt;

  Attachment({
    this.id,
    this.productId,
    this.image,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory Attachment.fromJson(Map<String, dynamic> json) => Attachment(
    id: json["id"],
    productId: json["product_id"],
    image: json["image"],
    status: json["status"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "product_id": productId,
    "image": image,
    "status": status,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt,
  };
}
