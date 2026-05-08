import 'dart:convert';

import 'package:gadge_trade_plus/common_model/products_reponse.dart';

ProductResponse productResponseFromJson(String str) => ProductResponse.fromJson(json.decode(str));

String productResponseToJson(ProductResponse data) => json.encode(data.toJson());

class ProductResponse {
  bool? status;
  String? message;
  List<ProductData>? product;

  ProductResponse({
    this.status,
    this.message,
    this.product,
  });

  factory ProductResponse.fromJson(Map<String, dynamic> json) => ProductResponse(
        status: json["status"],
        message: json["message"],
        product: json["product"] == null ? [] : List<ProductData>.from(json["product"]!.map((x) => ProductData.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "product": product == null ? [] : List<dynamic>.from(product!.map((x) => x.toJson())),
      };
}
