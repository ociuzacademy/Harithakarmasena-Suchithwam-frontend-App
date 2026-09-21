import 'dart:convert';
import 'dart:io';

import 'package:suchithvam_app/screens/user_models/emplo_profile_man/model/emplo_model.dart';
import 'package:http/http.dart' as http;

Future<EmployeeProfileModel> employeeProfile(
    {required String name,
    required String email,
    required String phone,
    required String password,
    required String image,
    }) async {
  try {
    final res = await http.get(Uri.parse('https://8w873g22-8002.inc1.devtunnels.ms/employeeapp/profile/{employee_id}/'));
    if (res.statusCode == 200) {
      final Map<String, dynamic> decoded = jsonDecode(res.body);
      final response = EmployeeProfileModel.fromJson(decoded);
      return response;
    }
    else {
      throw Exception('Failed to load response');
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
