import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class CompleteRejectScreen extends StatefulWidget {
  const CompleteRejectScreen({super.key, required this.empId});
  final String empId;

  @override
  State<CompleteRejectScreen> createState() => _CompleteRejectScreenState();
}

class _CompleteRejectScreenState extends State<CompleteRejectScreen> {
  List<Map<String, dynamic>> completedSubmissions = [];
  List<Map<String, dynamic>> rejectedSubmissions = [];
  String? id;

  @override
  @override
  void initState() {
    super.initState();
    id = widget.empId;


    if (id == null || id!.isEmpty) {
      print("Error: Employee ID is null or empty");
      return;
    }
    print('Employee ID: $id');
    fetchCompletedSubmissions();
    fetchRejectedSubmissions();
  }

 Future<void> fetchCompletedSubmissions() async {
  final url =
      "https://417sptdw-8001.inc1.devtunnels.ms/employeeapp/waste-submissions/completed/$id/";
  print("Fetching completed submissions from: $url");

  try {
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final responseData = json.decode(response.body);

      if (responseData is List) {  // ✅ FIXED: Expecting a List instead of Map
        setState(() {
          completedSubmissions = responseData.map((item) {
            return {
              "id": item["id"],
              "user_name": item["user_name"],
              "user_address": item["user_address"],
              "date": item["date"],
              "time": item["time"],
              "status": item["status"],
              "description": item["description"] ?? "No description",
              "categories": item["category_names"].join(", "), // ✅ Convert list to string
              "total_price": item["total_price"]
            };
          }).toList();
        });

        print("✅ Completed submissions fetched successfully: $completedSubmissions");
      } else {
        print("❌ Invalid response format (expected list): ${response.body}");
      }
    } else {
      print("❌ Failed to fetch completed submissions: ${response.statusCode}");
    }
  } catch (error) {
    print("❌ Error fetching completed submissions: $error");
  }
}

Future<void> fetchRejectedSubmissions() async {
  final url =
      "https://417sptdw-8001.inc1.devtunnels.ms/employeeapp/waste-submissions/rejected/$id/";
  print("Fetching rejected submissions from: $url");

  try {
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final responseData = json.decode(response.body);

      if (responseData is List) {  // ✅ FIXED: Expect List and handle it properly
        setState(() {
          rejectedSubmissions = responseData.map((item) {
            return {
              "id": item["id"],
              "user_name": item["user_name"],
              "user_address": item["user_address"],
              "date": item["date"],
              "time": item["time"],
              "status": item["status"],
             // "description": item["description"] ?? "No description",
              "categories": item["category_names"].join(", "), 
             // "total_price": item["total_price"]
            };
          }).toList();
        });

        print("✅ Rejected submissions fetched successfully: $rejectedSubmissions");
      } else if (responseData is Map<String, dynamic> && responseData.containsKey("message")) {
        // ✅ FIXED: Handling cases where no rejected submissions exist
        print("ℹ️ ${responseData['message']}");
        setState(() {
          rejectedSubmissions = []; // Clear rejected submissions list
        });
      } else {
        print("❌ Invalid response format: ${response.body}");
      }
    } else {
      print("❌ Failed to fetch rejected submissions: ${response.statusCode}");
    }
  } catch (error) {
    print("❌ Error fetching rejected submissions: $error");
  }
}

 
 @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            "Waste Submissions",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          backgroundColor: Colors.green[700],
          bottom: const TabBar(
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            tabs: [
              Tab(text: "Completed"),
              Tab(text: "Rejected"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildSubmissionList(completedSubmissions, Colors.green),
            _buildSubmissionList(rejectedSubmissions, Colors.red),
          ],
        ),
      ),
    );
  }

  Widget _buildSubmissionList(
      List<Map<String, dynamic>> submissions, Color color) {
    if (submissions.isEmpty) {
      return const Center(
        child: Text(
          "No submissions found.",
          style: TextStyle(fontSize: 16, color: Colors.grey),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(10),
      itemCount: submissions.length,
      itemBuilder: (context, index) {
        final submission = submissions[index];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 8),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildRow(Icons.person, "Name", submission["user_name"]),
                _buildRow(Icons.home, "Address", submission["user_address"]),
                _buildRow(Icons.calendar_today, "Date", submission["date"]),
                _buildRow(Icons.access_time, "Time", submission["time"]),
                _buildRow(Icons.category, "Category", submission["categories"]),
                _buildRow(Icons.attach_money, "Total Price",
                    "₹${submission["total_price"]}"),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildRow(IconData icon, String label, String? value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.grey[700]),
          const SizedBox(width: 8),
          Text(
            "$label:",
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(width: 5),
          Expanded(
            child: Text(
              value ?? "N/A",
              style: const TextStyle(color: Colors.black87),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
