import 'dart:convert';

import 'package:http/http.dart' as http;

import '../model/productmodal.dart';

class ApiService{
  Future<List<UserModel>>fetchProduct()async{
    final response=await http.get(Uri.parse("https://fakestoreapi.com/products"));
    if(response.statusCode==200){
      List jsonList=json.decode(response.body);
      return jsonList.map((json)=>UserModel.fromJson(json)).toList();
    }else{
      throw Exception('faild load product');
    }
  }



}
