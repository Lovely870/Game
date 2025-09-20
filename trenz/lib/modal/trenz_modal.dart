

import 'dart:convert';

TrenzModal userModalFromJson(String str) => TrenzModal.fromJson(json.decode(str));

String userModalToJson(TrenzModal data) => json.encode(data.toJson());

class TrenzModal {
  bool? success;
  List<Product>? products;

  TrenzModal({
    this.success,
    this.products,
  });

  factory TrenzModal.fromJson(Map<String, dynamic> json) => TrenzModal(
    success: json["success"],
    products: json["products"] == null ? [] : List<Product>.from(json["products"]!.map((x) => Product.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "products": products == null ? [] : List<dynamic>.from(products!.map((x) => x.toJson())),
  };
}

class Product {
  int? id;
  String? name;
  String? mrp;
  String? discount;
  String? price;
  String? category;
  String? image;

  Product({
    this.id,
    this.name,
    this.mrp,
    this.discount,
    this.price,
    this.category,
    this.image,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json["id"],
    name: json["name"],
    mrp: json["mrp"],
    discount: json["discount"],
    price: json["price"],
    category: json["category"],
    image: json["image"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "mrp": mrp,
    "discount": discount,
    "price": price,
    "category": category,
    "image": image,
  };
}
