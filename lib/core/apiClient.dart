import 'dart:convert';
import 'package:http/http.dart' as http;
import '../data/UserModel.dart';

Future<List<UserModel>> apiClient()async{
  var url=Uri.parse("https://jsonplaceholder.typicode.com/users");
 try{
   var response=await http.get(url);
   if(response.statusCode==200){
     var responseBody=json.decode(response.body);
     return responseBody.map<UserModel>((data)=>UserModel.fromJson(data)).toList();
   }
   else{
     return [];
   }
 }catch(e){
   throw Exception("API call failed");
 }
}