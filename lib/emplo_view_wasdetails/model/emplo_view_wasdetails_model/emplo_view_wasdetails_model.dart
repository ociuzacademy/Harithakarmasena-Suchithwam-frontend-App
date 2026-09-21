import 'dart:convert';

// Function to parse JSON list
List<EmploViewWasteDetailsModel> emploViewWasteDetailsListFromJson(String str) {
  final jsonData = json.decode(str);
  return List<EmploViewWasteDetailsModel>.from(
      jsonData.map((x) => EmploViewWasteDetailsModel.fromJson(x)));
}

// Function to convert list to JSON
String emploViewWasteDetailsListToJson(List<EmploViewWasteDetailsModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

// Model class
class EmploViewWasteDetailsModel {
  int id;
  String name;
  String address;
  int wardNumber;
  String ward;
  String phone;
  String location;
  DateTime date;
  String time;
  String categories;
  int? kilo; // Nullable
  int? totalPrice; // Nullable and casted to double for safety
  String? paymentStatus; // Nullable
  String? cashStatus; // Nullable
  String employeeId;

  EmploViewWasteDetailsModel({
    required this.id,
    required this.name,
    required this.address,
    required this.wardNumber,
    required this.ward,
    required this.phone,
    required this.location,
    required this.date,
    required this.time,
    required this.categories,
    this.kilo, // Nullable
    this.totalPrice, // Nullable
    this.paymentStatus, // Nullable
    this.cashStatus, // Nullable
    required this.employeeId,
  });

  // Factory constructor to handle JSON parsing safely
  factory EmploViewWasteDetailsModel.fromJson(Map<String, dynamic> json) {
    return EmploViewWasteDetailsModel(
      id: json['id'] != null
          ? (json['id'] as num).toInt()
          : 0, // Default to 0 if null
      name: json["name"],
      address: json["address"],
      wardNumber: json["ward_number"],
      ward: json["ward"],
      phone: json["phone"],
      location: json["location"],
      date: DateTime.parse(json["date"]),
      time: json["time"],
      categories: json["categories"],
      kilo: json['kilo'] != null ? (json['kilo'] as num).toInt() : 0,
      totalPrice: json['total_price'] != null
          ? (json['total_price'] as num).toInt()
          : 0,
      // Repeat for other numerical fields
      paymentStatus: json["payment_status"],
      cashStatus: json["cash_status"],
      employeeId: json["employee_id"],
    );
  }

  // Convert object to JSON
  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "address": address,
        "ward_number": wardNumber,
        "ward": ward,
        "phone": phone,
        "location": location,
        "date":
            "${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}",
        "time": time,
        "categories": categories,
        "kilo": kilo, // Will remain null if not provided
        "total_price": totalPrice, // Will remain null if not provided
        "payment_status": paymentStatus, // Will remain null if not provided
        "cash_status": cashStatus, // Will remain null if not provided
        "employee_id": employeeId,
      };

  List<EmploViewWasteDetailsModel> emploViewWasteDetailsListFromJson(
      String str) {
    final jsonData = json.decode(str);
    return List<EmploViewWasteDetailsModel>.from(
        jsonData.map((x) => EmploViewWasteDetailsModel.fromJson(x)));
  }

  String emploViewWasteDetailsListToJson(
          List<EmploViewWasteDetailsModel> data) =>
      json.encode(List<dynamic>.from(data.map((x) => x.toJson())));
}
