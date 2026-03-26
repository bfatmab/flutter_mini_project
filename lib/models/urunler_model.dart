import 'package:flutter/foundation.dart';

class ProductModel {
  final List<Product> products;
  final List<Category> cats;

  ProductModel(this.products, this.cats);

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    final List jsonUrunler = json['urunler'];
    final List jsonKategoriler = json['kategoriler'];

    return ProductModel(
      jsonUrunler.map((e) => Product.fromJson(e)).toList(),
      jsonKategoriler.map((e) => Category.fromjson(e)).toList(),
    );
  }
}

class Product {
  final int id;
  final int kategori;
  final String isim;
  final String resim;

  Product(this.id, this.kategori, this.isim, this.resim);

  Product.fromJson(Map<String, dynamic> json)
    : id = json['id'],
      kategori = json['kategori'],
      isim = json['isim'],
      resim = json['resim'];
}

class Category {
  final int id;
  final String isim;

  Category(this.id, this.isim);

  Category.fromjson(Map<String, dynamic> json)
    : id = json['id'],
      isim = json['isim'];
}
