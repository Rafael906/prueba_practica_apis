import 'dart:convert';

class Categoria{
final int? id;
final String name;
final String? image;
final int? slug;

Categoria({
  this.id,
  required this.name,
  required this.image,
  this.slug,
});

}