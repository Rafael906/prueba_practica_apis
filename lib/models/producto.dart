import 'dart:convert';

import 'package:prueba_practica/models/categoria.dart';

class Producto{
  final int? id;
  final String title;
  final String? slug;
  final int? price;
  Categoria category;
  String images;

  Producto({
    this.id,
    required this.title,
    required this.slug,
    this.price,
     required this.category,
     required this.images
  });

  factory Producto.fromJson(Map<String,dynamic>json){
    return Producto(
      id: json['id'],
      title: json['title'],
      slug: json['slug'],
      price: json['price'],
      category: json['category'],
      images: json['images'],
    );
  }
  Map<String,dynamic>toJson(){
    return{

      'id':id,
      'title':title,
      'slug':slug,
      'price':price,
      'category':category,
      'images':images,
    };
  }
}