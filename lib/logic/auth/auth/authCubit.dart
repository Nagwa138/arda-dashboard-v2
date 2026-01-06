import 'dart:convert';

import 'package:aser_dash_board/repositories/api/api%20consumer/apiConsumer.dart';
import 'package:aser_dash_board/repositories/api/enpoint/enpoint.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:get_storage/get_storage.dart';

import 'authState.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(FirstState());

  static AuthCubit get(context) => BlocProvider.of(context);
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  TextEditingController name = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController createPassword = TextEditingController();
  TextEditingController createPasswordConfirm = TextEditingController();
  TextEditingController emailForgotPassword = TextEditingController();
  TextEditingController verifyCode = TextEditingController();

  TextEditingController phone = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController confirmPassword = TextEditingController();
  TextEditingController passwordLogin = TextEditingController();
  TextEditingController emailLogin = TextEditingController();

  // final storage = const GetStorage();

  final storage = GetStorage();

  // Register Method
  void Register() async {
    try {
      emit(AuthLoadingState());
      var response = await ApiConsumer().post(uri: EndPoint.register, rawData: {
        'name': name.text.trim(),
        'email': email.text.trim(),
        'phoneNumber': phone.text.trim(),
        'password': password.text,
        'ConfirmPassword': confirmPassword.text,
      });
      var jsonBody = json.decode(response.body);
      print(jsonBody.toString());
      if (response.statusCode == 200) {
        emit(AuthSuccessful());
      } else {
        emit(AuthError(error: jsonBody['message']));
      }
    } catch (e) {
      print(e.toString());
      emit(AuthError(error: e.toString()));
    }
  }

  ///////////////////////////////////////////////////////
// login Method

  void login() async {
    try {
      // Log the request data (avoid logging sensitive information like passwords)
      print(
          '********** Sending login request with email: ${emailLogin.text.trim()}');

      // Emit loading state
      emit(LoginLoading());

      // Send POST request
      var response = await ApiConsumer().post(
        uri: EndPoint.login,
        rawData: {
          'email': emailLogin.text.trim(),
          'password': passwordLogin.text,
        },
      );

      // Log the response status code
      print('********** Response Status Code: ${response.body}');

      // Decode the response body
      var jsonBody;
      try {
        jsonBody = json.decode(response.body);
      } catch (e) {
        print('********** Failed to decode JSON response: $e');
        emit(LoginError("Unexpected response from server. Please try again."));
        return;
      }

      // Check if the response contains expected data
      if (response.statusCode == 200 &&
          jsonBody['data'] != null &&
          jsonBody['data']['token'] != null) {
        // Save the token to local storage
        storage.write('token', jsonBody['data']['token']);
        // await storage.write(key: "token", value: jsonBody['data']['token']);

        // Retrieve and log the token
        var token = await storage.read('token');
        print("Login token: $token");

        // Emit success state
        emit(LoginLoaded());
      } else {
        // Emit error state with the server's error message
        String errorMessage =
            jsonBody["message"] ?? "Invalid credentials or server error.";
        print('********** Login failed: $errorMessage');
        emit(LoginError(errorMessage));
      }
    } catch (error, stackTrace) {
      // Log the error and stack trace for debugging
      print('********** \n Error: $error \n Stack Trace: $stackTrace');

      // Emit a generic error state
      emit(LoginError("An error occurred while logging in. Please try again."));
    }
  }

  bool isVisible = true;
  void togglePasswordVisibility() {
    isVisible = !isVisible;
    emit(PasswordVisibilityChanged());
  }

  verifyCodeSentToUser({required String email}) async {
    emit(VerifyCodeLoading());
    var req = await http.post(
      Uri.parse("${EndPoint.apiUrl}Accounts/verify"),
      body: {
        'Email': email,
        'VerificationCode': verifyCode.text,
      },
    );
    var databody = json.decode(req.body);
    print(req.body);
    if (req.statusCode == 200) {
      emit(VerifyCodeSuccess());
    } else {
      emit(VerifyCodeError(databody['message']));
    }
  }

  sendCode({required String email}) async {
    emit(ForgotPasswordLoading());
    var req = await http.get(
      Uri.parse("${EndPoint.apiUrl}Accounts/sendVerificationCode?email=$email"),
      headers: {
        'Content-Type': 'application/json',
      },
    );
    var databody = json.decode(req.body);
    print(req.body);
    if (req.statusCode == 200) {
      emit(ForgotPasswordSuccess());
    } else {
      emit(ForgotPasswordError(databody['message']));
    }
  }

  createNewPassword({
    required String email,
  }) async {
    emit(ChangePasswordLoading());
    var req = await http.post(
      Uri.parse("${EndPoint.apiUrl}Accounts/ForgetPassword"),
      body: {
        'Email': email,
        'NewPassword': confirmPassword.text,
      },
    );
    var databody = json.decode(req.body);
    print(req.body);
    if (req.statusCode == 200) {
      emit(ChangePasswordSuccess());
    } else {
      emit(ChangePasswordError(databody['message']));
    }
  }
}
