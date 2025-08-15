// To parse this JSON data, do
//
//     final getProductsModel = getProductsModelFromJson(jsonString);

import 'dart:convert';

import 'package:api_call/model/product.dart';

GetAllProductsModel getProductsModelFromJson(String str) => GetAllProductsModel.fromJson(json.decode(str));

String getProductsModelToJson(GetAllProductsModel data) => json.encode(data.toJson());

class GetAllProductsModel {
  List<Product>? products;
  int? total;
  int? skip;
  int? limit;

  GetAllProductsModel({
    this.products,
    this.total,
    this.skip,
    this.limit,
  });

  factory GetAllProductsModel.fromJson(Map<String, dynamic> json) => GetAllProductsModel(
    products: json["products"] == null ? [] : List<Product>.from(json["products"]!.map((x) => Product.fromJson(x))),
    total: json["total"],
    skip: json["skip"],
    limit: json["limit"],
  );

  Map<String, dynamic> toJson() => {
    "products": products == null ? [] : List<dynamic>.from(products!.map((x) => x.toJson())),
    "total": total,
    "skip": skip,
    "limit": limit,
  };
}




