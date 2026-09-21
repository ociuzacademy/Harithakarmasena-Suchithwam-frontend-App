// To parse this JSON data, do
//
//     final emploViewWasteDetailsModel = emploViewWasteDetailsModelFromJson(jsonString);

import 'dart:convert';

EmploViewWasteDetailsModel emploViewWasteDetailsModelFromJson(String str) => EmploViewWasteDetailsModel.fromJson(json.decode(str));

String emploViewWasteDetailsModelToJson(EmploViewWasteDetailsModel data) => json.encode(data.toJson());

class EmploViewWasteDetailsModel {
    String message;
    WasteSubmission wasteSubmission;
    Payment payment;

    EmploViewWasteDetailsModel({
        required this.message,
        required this.wasteSubmission,
        required this.payment,
    });

    factory EmploViewWasteDetailsModel.fromJson(Map<String, dynamic> json) => EmploViewWasteDetailsModel(
        message: json["message"],
        wasteSubmission: WasteSubmission.fromJson(json["waste_submission"]),
        payment: Payment.fromJson(json["payment"]),
    );

    Map<String, dynamic> toJson() => {
        "message": message,
        "waste_submission": wasteSubmission.toJson(),
        "payment": payment.toJson(),
    };
}

class Payment {
    int id;
    String cashStatus;
    String totalPrice;

    Payment({
        required this.id,
        required this.cashStatus,
        required this.totalPrice,
    });

    factory Payment.fromJson(Map<String, dynamic> json) => Payment(
        id: json["id"],
        cashStatus: json["cash_status"],
        totalPrice: json["total_price"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "cash_status": cashStatus,
        "total_price": totalPrice,
    };
}

class WasteSubmission {
    int id;
    String status;
    String kilo;
    String description;
    String totalPrice;

    WasteSubmission({
        required this.id,
        required this.status,
        required this.kilo,
        required this.description,
        required this.totalPrice,
    });

    factory WasteSubmission.fromJson(Map<String, dynamic> json) => WasteSubmission(
        id: json["id"],
        status: json["status"],
        kilo: json["kilo"],
        description: json["description"],
        totalPrice: json["total_price"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "status": status,
        "kilo": kilo,
        "description": description,
        "total_price": totalPrice,
    };
}
