import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:singularity/feature/auth/presentation/cubit/login_cubit.dart';
import 'package:singularity/feature/auth/presentation/cubit/login_cubit_state.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  Widget textfield(TextEditingController input, String title,
      String autofillhint, String hintText, IconData prefixIcon,
      {TextInputType? textinput}) {
    return Padding(
      padding: const EdgeInsets.only(top: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
                color: Colors.black, fontWeight: FontWeight.bold),
          ),
          const SizedBox(
            height: 15,
          ),
          TextField(
            autocorrect: true,
            keyboardType: textinput,
            textInputAction: TextInputAction.next,
            autofillHints: [autofillhint],
            controller: input,
            decoration: InputDecoration(
                focusColor: Colors.black,
                fillColor: Colors.blueAccent,
                hintText: hintText,
                prefixIcon: Icon(
                  prefixIcon,
                  color: Colors.black,
                ),
                hintStyle: const TextStyle(color: Colors.grey),
                enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: const BorderSide(color: Colors.black)),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: const BorderSide(
                    color: Colors.black,
                    width: 2,
                  ),
                )),
          ),
        ],
      ),
    );
  }

  Widget animatedRoleDropdown() {
    return BlocBuilder<LoginCubit, LoginCubitState>(
      builder: (context, state) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black),
              borderRadius: BorderRadius.circular(15),
            ),
            child: ListTile(
              title: Text(state.role.name),
              trailing: AnimatedRotation(
                turns: isDropdownOpen ? 0.5 : 0,
                duration: const Duration(milliseconds: 250),
                child: const Icon(Icons.keyboard_arrow_down),
              ),
              onTap: () {
                setState(() {
                  isDropdownOpen = !isDropdownOpen;
                });
              },
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            alignment: Alignment.topCenter,
            child: isDropdownOpen
                ? Column(
                    children: Userrole.values.map((item) {
                      return ListTile(
                        title: Text(item.name),
                        onTap: () {
                          context.read<LoginCubit>().change_role(item);
                          setState(() {
                            isDropdownOpen = false;
                          });
                        },
                      );
                    }).toList(),
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }

  bool isDropdownOpen = false;
  final email = TextEditingController();
  final password = TextEditingController();

  @override
  void initState() {
    super.initState();
    email.text = "drajayasudha@gmail.com";
    password.text = "123";
  }

  @override
  void dispose() {
    super.dispose();
    email.dispose();
    password.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginCubit, LoginCubitState>(
      listener: (context, state) {
        if (state.log == loginStatus.failed) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.err),
            ),
          );
        }
      },
      child: Scaffold(
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              child: Card(
                color: Colors.white,
                child: Container(
                  decoration:
                      BoxDecoration(borderRadius: BorderRadius.circular(20)),
                  width: 350,
                  child: Padding(
                    padding: const EdgeInsets.only(
                        top: 18.0, left: 18, right: 18, bottom: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Welcome back",
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: 25,
                              fontWeight: FontWeight.bold),
                        ),
                        const Text(
                          "Sign in to view you attendance",
                          style: TextStyle(
                              color: Colors.grey, fontWeight: FontWeight.bold),
                        ),
                        textfield(
                            email,
                            "Gmail",
                            textinput: TextInputType.emailAddress,
                            AutofillHints.email,
                            "Your Email",
                            Icons.email_outlined),
                        textfield(password, "Password", AutofillHints.password,
                            "Your password", Icons.remove_red_eye),
                        const SizedBox(
                          height: 15,
                        ),
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Text("Keep me signed in"),
                            Text(
                              "Forgot password?",
                              style: TextStyle(color: Colors.deepPurple),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 25,
                        ),
                        const Text(
                          "Login as",
                          style: TextStyle(
                              color: Colors.black, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(
                          height: 25,
                        ),
                        animatedRoleDropdown(),
                        Padding(
                          padding: const EdgeInsets.only(top: 35.0, bottom: 25),
                          child: SizedBox(
                            width: double.infinity,
                            height: 60,
                            child: BlocBuilder<LoginCubit, LoginCubitState>(
                              builder: (context, state) {
                                return ElevatedButton(
                                  onPressed: () {
                                    context.read<LoginCubit>().Login(
                                          email: email.text.trim(),
                                          password: password.text,
                                          role: state.role.name.toUpperCase(),
                                        );
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF4f46e5),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                  ),
                                  child: const Text(
                                    "Sign in",
                                    style: TextStyle(color: Colors.white),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
