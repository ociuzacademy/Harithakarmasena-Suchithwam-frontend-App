import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/emplo_prof_bloc.dart';

class EmployeeProfilePage extends StatefulWidget {
  final String employeeId;
  const EmployeeProfilePage({super.key, required this.employeeId});

  @override
  State<EmployeeProfilePage> createState() => _EmployeeProfilePageState();
}

class _EmployeeProfilePageState extends State<EmployeeProfilePage> {
  String? emploId;

  @override
  void initState() {
    super.initState();
    emploId = widget.employeeId;

    // Fetch employee profile on page load
    context.read<EmploProfBloc>().add(
          EmploProfEvent.employeeProMan(
            employeeId: widget.employeeId,
            name: "",
            email: "",
            phone: "",
            password: "",
            image: "",
          ),
        );
  }

  // Fix: Ensure image URL is absolute
  String getFullImageUrl(String imagePath) {
    const String baseUrl = "https://8w873g22-8002.inc1.devtunnels.ms/";
    if (imagePath.startsWith("http")) {
      return imagePath;
    }
    return "$baseUrl$imagePath";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Employee Profile")),
      body: BlocListener<EmploProfBloc, EmploProfState>(
        listener: (context, state) {
          state.when(
            initial: () {},
            loading: () {},
            success: (user) {},
            error: (message) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content:
                      Text(message, style: const TextStyle(color: Colors.red)),
                ),
              );
            },
          );
        },
        child: BlocBuilder<EmploProfBloc, EmploProfState>(
          builder: (context, state) {
            return state.when(
              initial: () => const Center(child: Text("No Data Available")),
              loading: () => const Center(child: CircularProgressIndicator()),
              success: (employeeData) => Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.blueAccent, Colors.indigoAccent],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 30),
                    Center(
                      child: CircleAvatar(
                        radius: 60,
                        backgroundImage: employeeData.image.isNotEmpty
                            ? NetworkImage(getFullImageUrl(employeeData.image))
                            : const AssetImage('assets/default_avatar.png')
                                as ImageProvider,
                      ),
                    ),
                    const SizedBox(height: 15),
                    Text(
                      employeeData.name,
                      style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white),
                    ),
                    Text(
                      employeeData.email,
                      style:
                          const TextStyle(fontSize: 16, color: Colors.white70),
                    ),
                    const SizedBox(height: 20),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          borderRadius:
                              BorderRadius.vertical(top: Radius.circular(30)),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black26,
                              blurRadius: 10,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            buildInfoRow(
                                "Employee ID", employeeData.employeeId),
                            buildInfoRow("Phone", employeeData.phone),
                            buildInfoRow("Password", employeeData.password),
                            const SizedBox(height: 20),
                            // Center(
                            //   child: ElevatedButton(
                            //     onPressed: () {
                            //       // Add edit profile action
                            //     },
                            //     style: ElevatedButton.styleFrom(
                            //       padding: const EdgeInsets.symmetric(
                            //           horizontal: 30, vertical: 12),
                            //       shape: RoundedRectangleBorder(
                            //         borderRadius: BorderRadius.circular(20),
                            //       ),
                            //     ),
                            //     child: const Text("Edit Profile"),
                            //   ),
                            // ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              error: (message) => Center(
                child: Text(message, style: const TextStyle(color: Colors.red)),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Text(
            "$label: ",
            style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black87),
          ),
          Expanded(
            child: Text(
              value.isNotEmpty ? value : "N/A",
              style: const TextStyle(fontSize: 16, color: Colors.black54),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
