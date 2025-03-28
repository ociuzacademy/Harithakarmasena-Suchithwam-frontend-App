import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import '../../completed_rejected_screen/completed_rejected_page.dart';
import '../bloc/emplo_view_wasdetails_bloc.dart';
import '../model/emplo_view_wasdetails_model/emplo_view_wasdetails_model.dart';

class EmployeeHistoryView extends StatefulWidget {
  const EmployeeHistoryView({super.key, required this.emploId});
  final String emploId;

  @override
  State<EmployeeHistoryView> createState() => _EmployeeHistoryViewState();
}

class _EmployeeHistoryViewState extends State<EmployeeHistoryView> {
  String? emploId;
  String paymentMethod = "Cash";
  String cashPaymentStatus = "Unpaid";
  // TextEditingController kiloController = TextEditingController();
  // TextEditingController descriptionController = TextEditingController();
  // TextEditingController totalAmountController = TextEditingController();
  String? wasteSubmissionId;

  Map<int, TextEditingController> kiloController = {};
  Map<int, TextEditingController> descriptionController = {};
  Map<int, TextEditingController> totalAmountController = {};
  // String? cashStatus;
  @override
  void initState() {
    super.initState();
    emploId = widget.emploId;
    if (emploId != null) {
      context.read<EmploViewWasdetailsBloc>().add(
          EmploViewWasdetailsEvent.emplUserViewwastDet(
              id: '',
              name: '',
              address: '',
              ward: '',
              phone: '',
              location: '',
              date: '',
              time: '',
              category: '',
              kilo: '',
              totalPrice: '',
              paymentStatus: '',
              cashStatus: '',
              emploId: emploId!,
              wardNo: ''));
    }
  }

  Future<void> postDetails(
      String status, int id, String? cashStatus, String? paymentStatus) async {
    try {
      print("Updating waste submission...");
      print(cashStatus);
      print('paymanet ==================$paymentStatus');
      final url = Uri.parse(
          'https://417sptdw-8001.inc1.devtunnels.ms/employeeapp/waste-submission/update/${id.toString()}/');
      print(url);

      final Map<String, dynamic> requestBody = {
        "kilo": kiloController[id]?.text.isNotEmpty ?? false
            ? kiloController[id]!.text
            : "0",
        "total_price": totalAmountController[id]?.text.isNotEmpty ?? false
            ? totalAmountController[id]!.text
            : "0.00",
        // "description": (cashStatus == "unpaid" &&
        //         descriptionController[id]?.text.isNotEmpty == true)
        //     ? descriptionController[id]!.text
        //     : "No description provided",
      };

      print("Cash Status: $cashStatus");
      print("Request Body: $requestBody");

      final response = await http.put(
        url,
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json"
        },
        body: jsonEncode(requestBody),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = jsonDecode(response.body);
        debugPrint("Response Data: $responseData");

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Data updated successfully!"),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.push(context, MaterialPageRoute(
          builder: (context) {
            return CompleteRejectScreen(
              empId: emploId!,
            );
          },
        ));
      } else {
        debugPrint("Error: Failed to update data - ${response.body}");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Failed to update data: ${response.body}"),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      debugPrint("Exception: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error: $e"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  // void _confirmReject(int id, String? cashStatus) {
  //   if (cashStatus == "Unpaid") {
  //     showDialog(
  //       context: context,
  //       builder: (context) => AlertDialog(
  //         title: const Text("Warning"),
  //         content: const Text(
  //             "This payment is unpaid. Are you sure you want to reject it?"),
  //         actions: [
  //           TextButton(
  //             onPressed: () => Navigator.pop(context),
  //             child: const Text("Cancel"),
  //           ),
  //           TextButton(
  //             onPressed: () {
  //               Navigator.pop(context); // Close dialog
  //               postDetails('rejected', id, cashStatus);
  //             },
  //             child: const Text("Yes, Reject"),
  //           ),
  //         ],
  //       ),
  //     );
  //   } else {
  //     postDetails('rejected', id, cashStatus);
  //   }
  // }

  // @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ward Base"),
        backgroundColor: Colors.teal,
      ),
      body: BlocListener<EmploViewWasdetailsBloc, EmploViewWasdetailsState>(
        listener: (context, state) {
          state.when(
            initial: () {},
            loading: () {},
            success: (message) {},
            error: (error) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content:
                      Text(error, style: const TextStyle(color: Colors.red)),
                ),
              );
            },
          );
        },
        child: BlocBuilder<EmploViewWasdetailsBloc, EmploViewWasdetailsState>(
          builder: (context, state) {
            return state.when(
              initial: () => const Center(child: Text('No Data Found')),
              loading: () => const Center(child: CircularProgressIndicator()),
              success: (employeeData) {
                final List<EmploViewWasteDetailsModel> employees = employeeData;

                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListView.builder(
                    itemCount: employees.length,
                    itemBuilder: (context, index) {
                      var employee = employees[index];
                      kiloController.putIfAbsent(
                          employee.id, () => TextEditingController());
                      // descriptionController.putIfAbsent(
                      //     employee.id, () => TextEditingController());
                      totalAmountController.putIfAbsent(
                          employee.id, () => TextEditingController());

                      return Card(
                        elevation: 5,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        margin: const EdgeInsets.all(10),
                        child: Container(
                          padding: const EdgeInsets.all(15),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Name: ${employee.name}",
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold)),
                              Text("Address: ${employee.address}"),
                              Text("Phone: ${employee.phone}"),
                              Text("Ward: ${employee.ward}"),
                              Text("Location: ${employee.location}"),
                              Text("Date: ${employee.date}"),
                              Text("Time: ${employee.time}"),
                              // Align(
                              //   alignment: Alignment.topRight,
                              //   child: Column(
                              //     crossAxisAlignment: CrossAxisAlignment.end,
                              //     children: [

                              //     ],
                              //   ),
                              // ),
                              const Divider(),
                              Text(
                                  "Categories: ${employee.categories}"), // Fixed category field
                              paymentMethod == "Card"
                                  ? const Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text("Total Amount: ₹50",
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold)),
                                        Icon(Icons.check_box,
                                            color: Colors.green),
                                      ],
                                    )
                                  : TextFormField(
                                      controller:
                                          totalAmountController[employee.id],
                                      decoration: const InputDecoration(
                                          labelText: "Total Amount (₹)"),
                                      keyboardType: TextInputType.number,
                                    ),
                              TextFormField(
                                controller: kiloController[employee.id],
                                decoration: const InputDecoration(
                                    labelText: "Weight (Kg)"),
                                keyboardType: TextInputType.number,
                              ),
                              const SizedBox(height: 10),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text("Payment Method:"),
                                  DropdownButton<String>(
                                    value: paymentMethod,
                                    onChanged: (String? newValue) {
                                      setState(() {
                                        paymentMethod = newValue!;
                                      });
                                    },
                                    items: ["Card", "Cash"]
                                        .map<DropdownMenuItem<String>>(
                                            (String value) {
                                      return DropdownMenuItem<String>(
                                        value: value,
                                        child: Text(value),
                                      );
                                    }).toList(),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              paymentMethod == "Card"
                                  ? ElevatedButton(
                                      onPressed: () {},
                                      style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.blue),
                                      child: const Text("Payment History"),
                                    )
                                  : Column(
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            const Text("Cash Payment Status:"),
                                            DropdownButton<String>(
                                              value: cashPaymentStatus,
                                              onChanged: (String? newValue) {
                                                setState(() {
                                                  cashPaymentStatus = newValue!;
                                                });
                                              },
                                              items: [
                                                "Paid",
                                                "Unpaid"
                                              ].map<DropdownMenuItem<String>>(
                                                  (String value) {
                                                return DropdownMenuItem<String>(
                                                  value: value,
                                                  child: Text(value),
                                                );
                                              }).toList(),
                                            ),
                                          ],
                                        ),
                                        //const SizedBox(height: 10),
                                        // if (cashPaymentStatus == "Unpaid")
                                        //   TextFormField(
                                        //     controller: descriptionController[
                                        //         employee.id],
                                        //     decoration: const InputDecoration(
                                        //         labelText: "Description"),
                                        //     maxLines: 3,
                                        //   ),
                                      ],
                                    ),
                              const SizedBox(height: 10),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  ElevatedButton(
                                    onPressed: () {
                                      postDetails(
                                          'completed',
                                          employee.id,
                                          employee.cashStatus,
                                          employee.paymentStatus);
                                    },
                                    style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.green),
                                    child: const Text("Completed"),
                                  ),
                                  // ElevatedButton(
                                  //   onPressed: () {
                                  //     _confirmReject(
                                  //         employee.id, employee.cashStatus);
                                  //   },
                                  //   style: ElevatedButton.styleFrom(
                                  //       backgroundColor: Colors.red),
                                  //   child: const Text("Rejected"),
                                  // ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
              error: (message) => Center(
                child: Text(message, style: const TextStyle(color: Colors.red)),
              ),
            );
          },
        ),
      ),
    );
  }
}
