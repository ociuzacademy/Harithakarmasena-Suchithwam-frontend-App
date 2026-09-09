import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../login_model/login_model.dart';

Future<EmployeeLoginModel> emploayeeLogin({
  required String role,
  required String employeeId,
  required String password,
  required String id,
}) async {
  try {
    final bodyData = jsonEncode({
      "role": role,
      "employee_id": employeeId,
      "password": password,
      "id": id.isNotEmpty ? id : "0" 
    });
  final res = await http.post(
        Uri.parse(
            'https://417sptdw-8001.inc1.devtunnels.ms/employeeapp/login/'),
        headers: {"Content-Type": "application/json"},
        body: bodyData);
   if (res.statusCode == 200) {
      final Map<String, dynamic> decoded = jsonDecode(res.body);
      final response = EmployeeLoginModel.fromJson(decoded);
      
      return response;
    } else {
      throw Exception('Failed to load response ${res.statusCode}');
    }
  } on SocketException {
    throw Exception('Server error');
  } on HttpException {
    throw Exception('Something went wrong');
  } on FormatException {
    throw Exception('Bad request');
  } catch (e) {
    throw Exception(e.toString());
  }
}
