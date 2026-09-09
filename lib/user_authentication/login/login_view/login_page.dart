import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../employee_model/employee_home_page.dart';
import '../bloc/login_bloc.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();
  bool isLoading = false;
  bool isPasswordVisible = false;
  String? role;
  int? id;
  String? emplId;

  Future<void> login() async {
    FocusScope.of(context).unfocus();
    setState(() {
      isLoading = true;
    });

    emplId = emailController.text.trim();
    String emplPass = passController.text.trim();

    if (emplId!.isEmpty || emplPass.isEmpty) {
      showError("Please enter all details");
      setState(() => isLoading = false);
      return;
    }

    context.read<LoginBloc>().add(LoginBlocEvent.emploayeeLogin(
          // Fix: Correct event
          role: role ?? "Employee",
          employeeId: emplId!,
          password: emplPass,
          id: id?.toString() ?? "",
        ));
  }

  void showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  void showSuccess(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.green),
    );
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return BlocListener<LoginBloc, LoginBlocState>(
      listener: (context, state) {
        state.when(
            initial: () {},
            loading: () {
              setState(() {
                isLoading = true;
              });
            },
            success: (response) async {
              setState(() {
                isLoading = false;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                    content: Text('Registration successful!'),
                    backgroundColor: Colors.green),
              );
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => HomePage(
                    emploId: emplId!,
                  ),
                ),
              );
            },
            error: (error) {
              setState(() {
                isLoading = false;
              });
              showError(error);
            });
      },
      child: Scaffold(
        body: SingleChildScrollView(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 40, left: 18, right: 18),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Align(
                    alignment: Alignment.center,
                    child: SizedBox(
                      height: 0.6 * height,
                      width: width,
                      child: Image.asset(
                        'assets/images/3d-grassy-globe-with-trucks-trees-b.png',
                        height: 0.4 * height,
                        width: width,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Column(
                    children: [
                      TextFormField(
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter Email or Phone';
                          }
                          bool isEmail = RegExp(
                                  r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$")
                              .hasMatch(value);
                          bool isPhone = RegExp(r"^[0-9]{10}$").hasMatch(value);

                          if (!isEmail && !isPhone) {
                            return 'Enter a valid Email or Phone (10-digit number)';
                          }
                          return null;
                        },
                        controller: emailController,
                        decoration: const InputDecoration(
                          fillColor: Colors.white,
                          filled: true,
                          prefixIcon: Icon(
                            Icons.person_outline_outlined,
                            color: Color.fromARGB(255, 16, 82, 20),
                          ),
                          hintText: 'Email/Phone Number',
                          border: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.all(Radius.circular(15.0)),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        controller: passController,
                        obscureText: !isPasswordVisible,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Colors.white,
                          hintText: 'Password',
                          prefixIcon: const Icon(
                            Icons.lock_outline,
                            color: Color.fromARGB(255, 16, 82, 20),
                          ),
                          suffixIcon: IconButton(
                            icon: Icon(
                              isPasswordVisible
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                            ),
                            onPressed: () {
                              setState(() {
                                isPasswordVisible = !isPasswordVisible;
                              });
                            },
                          ),
                          border: const OutlineInputBorder(
                            borderRadius:
                                BorderRadius.all(Radius.circular(15.0)),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          fixedSize: Size.fromWidth(width),
                          side: const BorderSide(
                            color: Color.fromARGB(255, 70, 146, 72),
                          ),
                          backgroundColor: Colors.green,
                        ),
                        onPressed: login,
                        child: isLoading
                            ? const CircularProgressIndicator(
                                color: Colors.white)
                            : const Text(
                                'LOGIN',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                  color: Colors.white,
                                ),
                              ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
