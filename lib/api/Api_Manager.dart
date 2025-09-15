import 'dart:convert';

import 'package:e_commerce/api/end_point.dart';
import 'package:e_commerce/model/request/register_model_request.dart';
import 'package:e_commerce/model/response/auth_response.dart';
import 'package:http/http.dart' as http;

import '../model/request/login_model_request.dart';

class ApiManager{
static Future<AuthResponse> register({required RegisterModelRequest registerModel})async{
  var url= Uri.https(EndPoint.baseUrl,EndPoint.register);
  try {
    var response = await http.post(url,
    body: {
      "name": registerModel.name,
      "email": registerModel.email,
      "password": registerModel.password,
      "rePassword": registerModel.rePassword,
      "phone": registerModel.phone
    }
    );
    var responseBody = response.body;
    var json = jsonDecode(responseBody);
    return AuthResponse.fromJson(json);
  }catch(e){
 throw Exception(e);
  }
}

static Future<AuthResponse?> logIn({required LoginModelRequest loginRequest})async{
  var url= Uri.https(EndPoint.baseUrl,EndPoint.logIn);
  try {
    var response = await http.post(url,
    body: {
      "email":loginRequest.email,
      "password" : loginRequest.password
    }
    );

    var responseBody = response.body;
    var json = jsonDecode(responseBody);
    return AuthResponse.fromJson(json);
  }catch(e){
    throw Exception(e);
  }
}


}