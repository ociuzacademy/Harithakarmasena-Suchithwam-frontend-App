import 'dart:convert';
import 'dart:io';
import '../emplo_prof_model/emplo_prof_model.dart';
import 'package:http/http.dart' as http;

Future<EmployeeprofManage> employeeProMan({
  required String employeeId,
  required String name,
  required String email,
  required String phone,
  required String password,
  required String image,
}) async {
  try {
    final String url =
        'https://417sptdw-8001.inc1.devtunnels.ms/employeeapp/profile/$employeeId/';

    final res = await http.get(
      Uri.parse(url),
      headers: {"Content-Type": "application/json"},
    );

    if (res.statusCode == 200) {
      final Map<String, dynamic> decoded = jsonDecode(res.body);
      final response = EmployeeprofManage.fromJson(decoded);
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
