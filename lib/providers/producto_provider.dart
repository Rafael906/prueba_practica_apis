import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:prueba_practica/models/categoria.dart';
import 'package:prueba_practica/models/Producto.dart';
import 'package:prueba_practica/services/api_services.dart';

class ProductoProvider with ChangeNotifier{
  final ApiService _apiService =ApiService();
  List<Producto> _producto = [];
  bool _isLoading = false;

  List<Producto> get Productos => _producto;
  bool get _isloading => _isLoading;

  Future<void> fetchProductos() async{
    _isLoading = true;
    notifyListeners();

    try{
      final response = await _apiService.get('/productos');
      if(response.statusCode == 200){
        List<dynamic> data = jsonDecode(response.body);
        _producto = data.map((item) =>Producto.fromJson(item)).toList();
      }

    }catch (e){
      debugPrint('error fetchProductos: $e');
    }
    _isLoading = false;
    notifyListeners();
  }
  Future <bool> updateProductos(Producto producto) async{
    try{
    final (response.statusCode == 201){
    await fetchProductos();
    return true;
    }
  }
  }
}