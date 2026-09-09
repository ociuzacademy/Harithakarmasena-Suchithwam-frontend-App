// To parse this JSON data, do
//
//     final employeeLoginModel = employeeLoginModelFromJson(jsonString);

import 'dart:convert';

EmployeeLoginModel employeeLoginModelFromJson(String str) =>
    EmployeeLoginModel.fromJson(json.decode(str));

String employeeLoginModelToJson(EmployeeLoginModel data) =>
    json.encode(data.toJson());

class EmployeeLoginModel {
  String detail;
  String role;
  String id;

  EmployeeLoginModel({
    required this.detail,
    required this.role,
    required this.id,
  });

  factory EmployeeLoginModel.fromJson(Map<String, dynamic> json) =>
      EmployeeLoginModel(
        detail: json["detail"],
        role: json["role"],
        id: json["id"],
      );

  Map<String, dynamic> toJson() => {
        "detail": detail,
        "role": role,
        "id": id,
      };
  @override
  String toString() {
    return "EmployeeLoginModel(detail: $detail, role: $role, id: $id)";
  }
}
