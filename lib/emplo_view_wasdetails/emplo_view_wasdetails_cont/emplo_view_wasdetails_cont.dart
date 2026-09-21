import '../model/emplo_view_wasdetails_model/emplo_view_wasdetails_model.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:io';

Future<List<EmploViewWasteDetailsModel>> emplUserViewwastDet({
  required String id,
  required String name,
  required String address,
  required String ward,
  required String phone,
  required String location,
  required String date,
  required String time,
  required String category,
  required String kilo,
  required String totalPrice,
  required String paymentStatus,
  required String cashStatus,
  required String wardNo,
  required String employeeId,
}) async {
  try {
    if (employeeId.isEmpty) {
      throw Exception("Invalid employeeId: It cannot be empty.");
    }
    final String url =
        'https://8w873g22-8002.inc1.devtunnels.ms/employeeapp/employee/waste-submissions/$employeeId/';
    final res = await http.get(
      Uri.parse(url),
      headers: {"Content-Type": "application/json"},
    );
    if (res.statusCode == 200) {
      final List<dynamic> decoded = jsonDecode(res.body);
      final List<EmploViewWasteDetailsModel> response = decoded
          .map((data) => EmploViewWasteDetailsModel.fromJson(data))
          .toList();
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
