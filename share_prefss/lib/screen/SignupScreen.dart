import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../Provider/Signup_provider.dart';
import 'LoginScreen.dart';


class SignupScreen extends StatefulWidget {
  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  @override
  Widget build(BuildContext context) {
    var provider=Provider.of<Signup_provider>(context);
    return Scaffold(
      backgroundColor: Color(0xFFE9EDF5),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          child: Form(
            key: provider.keydata,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Icon(Icons.arrow_back_ios_new, color: Colors.grey),
                ),

                SizedBox(height: 20),
                Text("Create an account ✨",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                SizedBox(height: 6),
                Text("Welcome! Please enter your details.",
                    style: TextStyle(color: Colors.grey[700])),

                SizedBox(height: 10),

                Text("Name", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                SizedBox(height: 6),
                TextFormField(
                  controller:provider.nameController,
                  decoration: InputDecoration(
                    hintText: "Enter your name",
                    prefixIcon: Icon(Icons.person_outline, color: Colors.grey),
                    filled: true,
                    fillColor: Color(0xFFF5F5F7),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  validator: (value) {
                    if(value==null || value.isEmpty){
                      return "Enter Your name";
                    }
                    return null;
                  },
                ),

                SizedBox(height: 14),
                Text("Email", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                SizedBox(height: 6),
                TextFormField(
                  controller: provider.emailController,
                  decoration: InputDecoration(
                    hintText: "Enter your email",
                    prefixIcon: Icon(Icons.email_outlined, color: Colors.grey),
                    filled: true,
                    fillColor: Color(0xFFF5F5F7),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  validator: (value) {
                    if(value==null || value.isEmpty){
                      return "Enter Your Email";
                    }
                    return null;
                  },
                ),

                SizedBox(height: 10),
                Text("Password", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                SizedBox(height: 6),
                TextFormField(
                  controller: provider.passwordController,
                  obscureText: provider.Password,
                  decoration: InputDecoration(
                    hintText: "Enter your password",
                    prefixIcon: Icon(Icons.lock_outline, color: Colors.grey),
                    suffixIcon: IconButton( icon: Icon(provider.Password ? Icons.visibility_off : Icons.visibility,
                      color: Colors.grey,
                    ),
                      onPressed: () {
                        provider.togglePasswordVisibility();
                      },
                    ),
                    filled: true,
                    fillColor: Color(0xFFF5F5F7),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  validator: (value) {
                    if(value==null || value.isEmpty){
                      return "Enter Your password";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10),
                Text("Confirm Password", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                SizedBox(height: 6),
                TextFormField(
                  controller:provider.compasswordController,
                  obscureText:provider.comPassword,
                  decoration: InputDecoration(
                    hintText: "Enter your Confirm Password",
                    prefixIcon: Icon(Icons.lock_outline, color: Colors.grey),
                    suffixIcon: IconButton(
                      icon: Icon(
                        provider.comPassword? Icons.visibility_off : Icons.visibility,
                        color: Colors.grey,
                      ),
                      onPressed: () {
                        provider.toggleComPasswordVisibility();
                      },
                    ),
                    filled: true,
                    fillColor: Color(0xFFF5F5F7),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Enter Your Confirm Password";
                    } else if (value != provider.passwordController.text) {
                      return "Passwords do not match";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 16),

                ElevatedButton(
                  onPressed: () async {
                    Provider.of<Signup_provider>(context, listen: false).SignupMethod(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF1877F2),
                    minimumSize: Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text("Sign Up", style: TextStyle(fontSize: 16, color: Colors.white)),
                ),

                SizedBox(height: 18),
                Row(
                  children: [
                    Expanded(child: Divider(color: Colors.grey[300])),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Text("Or sign up with",
                          style: TextStyle(color: Colors.grey[600])),
                    ),
                    Expanded(child: Divider(color: Colors.grey[300])),
                  ],
                ),

                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                      width: 50,
                      height: 48,
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.grey.shade300),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.black12,
                              blurRadius: 4,
                              offset: Offset(2, 2)),
                        ],
                      ),
                      child: Image.asset("m/t.png",width: 300,height: 300,fit: BoxFit.cover,),
                    ),
                    Container(
                      width: 48,
                      height: 48,
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.grey.shade300),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.black12,
                              blurRadius: 4,
                              offset: Offset(2, 2)),
                        ],
                      ),
                      child: Image.asset("m/g.png",fit: BoxFit.cover,),
                    ),
                    Container(
                      width: 48,
                      height: 48,
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.grey.shade300),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.black12,
                              blurRadius: 4,
                              offset: Offset(2, 2)),
                        ],
                      ),
                      child: Image.asset("m/f.png"),
                    ),
                  ],
                ),

                SizedBox(height: 30),
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Already have an account?",
                          style: TextStyle(color: Colors.grey[700])),
                      SizedBox(width: 6),

                      TextButton(onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen(),));
                      }, child:Text("Log in",
                          style: TextStyle(
                              color: Colors.blue,
                              fontWeight: FontWeight.w600)),)
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}