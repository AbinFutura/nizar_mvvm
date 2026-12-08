import 'package:flutter/material.dart';
import 'package:mvvm_arc/features/auth/model/auth_request_model.dart';



class AuthFormViewModel extends ChangeNotifier {
  final formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool obscurePassword = true;

  void togglePasswordVisibility() {
    obscurePassword = !obscurePassword;
    notifyListeners();
  }

  AuthRequestModel createRequest() {
    return AuthRequestModel(
      email: emailController.text.trim(),
      password: passwordController.text,
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();

    super.dispose();
  }
}