import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../screen/LoginScreen.dart';
import '../screen/ProfileScreen.dart';


class Signup_provider with ChangeNotifier{

  /////////////////////////////////////////////// Signup Screen ///////////////////////////////

  bool Password = false;
  bool comPassword = false;
  var keydata=GlobalKey<FormState>();
  var nameController = TextEditingController();
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  var compasswordController = TextEditingController();

  void SignupMethod(BuildContext context)async{
    if (keydata.currentState!.validate()) {
      if (passwordController.text != compasswordController.text) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Password and Confirm Password do not match"),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        );
      } else {
        var prefs = await SharedPreferences.getInstance();
        await prefs.setString("name", nameController.text);
        await  prefs.setString("email", emailController.text);
        await prefs.setString("password", passwordController.text);
        await prefs.setBool("isLogin", true);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Account created successfully"),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => ProfileScreen()),
        );
      }
    }
  }
  void togglePasswordVisibility() {
    Password = !Password;
    notifyListeners();
  }
  void toggleComPasswordVisibility() {
    comPassword = !comPassword;
    notifyListeners();
  }

  /////////////////////////////////////////////// Login Screen /////////////////////////////////////


  bool PassWordLogins = false;
  var keydataLogin=GlobalKey<FormState>();
  final emailControllerLogin = TextEditingController();
  final passwordControllerLogin = TextEditingController();

  void loginMethod(BuildContext context)async{
    if (keydataLogin.currentState!.validate()) {
      var prefs = await SharedPreferences.getInstance();
      var saveEmail = prefs.getString("email");
      var savePassword = prefs.getString("password");

      if (saveEmail == null || savePassword == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("No account found. Please sign up first."),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        );
        return;
      }

      if (emailControllerLogin.text == saveEmail && passwordControllerLogin.text == savePassword) {
        await  prefs.setBool("isLogin", true);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Successfully Logged In"),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pushReplacement(context, MaterialPageRoute(builder:  (context) => ProfileScreen(),));
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Incorrect email or password"),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
  // void togglePasswordVisibility() {
  //   Password = !Password;
  //   notifyListeners();
  // }

  /////////////////////////////////////////////// Profile Screen ///////////////////////////////

  String name = "";
  String email = "";

  loadData() async {
    final prefs = await SharedPreferences.getInstance();
    name = prefs.getString("name") ?? "";
    email = prefs.getString("email") ?? "";
    notifyListeners();
  }

  logout(BuildContext context,) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool("isLogin", false);
    Navigator.pushReplacement(context,MaterialPageRoute(builder: (_) =>  LoginScreen()),);
  }

}