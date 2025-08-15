import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';

class Getgrocery {
  

   List<Map<String, dynamic>>  grocery =[];
  fetchdada ()async{
    final url = Uri.parse("https://www.themealdb.com/api/json/v1/1/categories.php");
    final response = await  http.get(url);
    if(response.statusCode == 200){

       final  fetchdata = jsonDecode(response.body);
       grocery = List<Map<String, dynamic>>.from(fetchdata["categories"]);

    }
    else{
       print("data not found");
    }
  }
  
}