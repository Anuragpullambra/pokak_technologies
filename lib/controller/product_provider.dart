import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../model/productmodal.dart';
import 'apiservice.dart';

class ProductProvider extends  ChangeNotifier{
  List<UserModel>_products=[];
  bool _isLoading=false;
  String?token;
  int? id;



  List<UserModel> get products=>_products;
  bool get isLoading=>_isLoading;

  final ApiService _apiService=ApiService();






  Future<bool> login(String username, String password) async {
    _isLoading = true;
    notifyListeners();

    final url = Uri.parse('https://fakestoreapi.com/auth/login');
    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "username": username,
        "password": password,
      }),
    );

    _isLoading = false;
    notifyListeners();

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      token = data['token'];
      return true;
    }
    return false;
  }
  Future<void>getProducts()async{
    _isLoading=true;
    notifyListeners();


    try{
      _products=await _apiService.fetchProduct();
    }catch(e){
      print("Error $e");
    }
    _isLoading=false;
    notifyListeners();

  }

  Future<UserModel> getProductById(int id) async {
    final response = await http.get(Uri.parse("https://yourapi.com/Products/$id"));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      return  UserModel.fromJson(data);

    } else {
      throw Exception("Failed to load product");
    }
  }


    }

