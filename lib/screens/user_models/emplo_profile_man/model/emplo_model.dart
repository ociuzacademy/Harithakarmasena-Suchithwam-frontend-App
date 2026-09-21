// To parse this JSON data, do
//
//     final employeeProfileModel = employeeProfileModelFromJson(jsonString);

import 'dart:convert';

EmployeeProfileModel employeeProfileModelFromJson(String str) => EmployeeProfileModel.fromJson(json.decode(str));

String employeeProfileModelToJson(EmployeeProfileModel data) => json.encode(data.toJson());

class EmployeeProfileModel {
    String employeeId;
    String name;
    String email;
    String phone; 
    String password;
    String image;

    EmployeeProfileModel({
        required this.employeeId,
        required this.name,
        required this.email,
        required this.phone,
        required this.password,
        required this.image,
    });

    factory EmployeeProfileModel.fromJson(Map<String, dynamic> json) => EmployeeProfileModel(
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
