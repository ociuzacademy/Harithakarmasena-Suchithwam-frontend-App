// To parse this JSON data, do
//
//     final employeeprofManage = employeeprofManageFromJson(jsonString);

import 'dart:convert';

EmployeeprofManage employeeprofManageFromJson(String str) => EmployeeprofManage.fromJson(json.decode(str));

String employeeprofManageToJson(EmployeeprofManage data) => json.encode(data.toJson());

class EmployeeprofManage {
    String employeeId;
    String name;
    String email;
    String phone;
    String password;
    String image;

    EmployeeprofManage({
        required this.employeeId,
        required this.name,
        required this.email,
        required this.phone,
        required this.password,
        required this.image,
    });

    factory EmployeeprofManage.fromJson(Map<String, dynamic> json) => EmployeeprofManage(
        employeeId: json["employee_id"],
        name: json["name"],
        email: json["email"],
        phone: json["phone"],
        password: json["password"],
        image: json["image"],
    );

    Map<String, dynamic> toJson() => {
        "employee_id": employeeId,
        "name": name,
        "email": email,
        "phone": phone,
        "password": password,
        "image": image,
    };
}
