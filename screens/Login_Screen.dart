//Look at class UserCredentials to see emails and passwords!
import 'package:facebook/screens/main_screen.dart';
import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  static const String routeName = "/LoginScreen";

  @override
  State<StatefulWidget> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isObscured = true;
  String? _authEmailError;
  String? _authPasswordError;
  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() {
    setState(() {
      _authEmailError = null;
      _authPasswordError = null;
    });

    if (_formKey.currentState!.validate()) {
      final email = _emailController.text.trim();
      final password = _passwordController.text;
      if (!UserCredentials.credentials.containsKey(email)) {
        setState(() {
          _authEmailError = "This email is not registered";
        });
        _formKey.currentState!.validate();
      } else if (UserCredentials.credentials[email] != password) {
        setState(() {
          _authPasswordError = "Incorrect Password";
        });
        _formKey.currentState!.validate();
      } else {
        Navigator.pushReplacementNamed(context, MainScreen.routeName);
      }

    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.fromLTRB(147, 74, 146, 62),
                  child: Container(
                    alignment: Alignment.center,
                    child: Image.asset(
                      "assets/images/App Rounded Logo.png",
                      scale: 5,
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.only(bottom: 24, left: 20, right: 20),
                  child: TextFormField(
                    controller: _emailController,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    onChanged: (value) {
                      if (_authEmailError != null) {
                        setState(() => _authEmailError = null);
                      }
                    },
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return "Email is Required";
                      }
                      final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
                      if (!emailRegex.hasMatch(value.trim())) {
                        return "Invalid Email";
                      }
                      if (_authEmailError !=null) {
                        return _authEmailError;
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Color(0xFFEEF2F8),
                      hintText: "Mobile Number or Email Address",
                      hintStyle: TextStyle(
                        fontSize: 16,
                        fontFamily: "Inter",
                        color: Color(0xFF898F9C),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: Color(0xFF1877F2), width: 1.5)
                      ),
                      errorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: Color(0xFFEE403D), width: 1.5)
                      ),
                      focusedErrorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(color: Color(0xFFEE403D), width: 1.5)
                      ),
                      errorStyle: TextStyle(
                        color: Color(0xFFEE403D),
                        fontSize: 14
                      )
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.only(bottom: 40, left: 20, right: 20),
                  child: TextFormField(
                    controller: _passwordController,
                    obscureText: _isObscured,
                    obscuringCharacter: '*',
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    onChanged: (value) {
                      if(_authPasswordError != null) {
                        setState(() => _authPasswordError = null);
                      }
                    },
                    validator: (value){
                      if (value == null || value.isEmpty){
                        return "Password is Required";
                      }
                      final specialCharRegex = RegExp(r'[!@#$%^&*(),.?":{}|<>]');
                      if(!specialCharRegex.hasMatch(value)){
                        return "Password Should Contain Special Characters";
                      }
                      if (_authPasswordError != null) {
                        return _authPasswordError;
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Color(0xFFEEF2F8),
                      hintText: "Password",
                      hintStyle: TextStyle(
                        fontSize: 16,
                        fontFamily: "Inter",
                        color: Color(0xFF898F9C),
                      ),
                      suffixIcon: IconButton(
                        onPressed: () => setState(() => _isObscured = !_isObscured ),
                        icon: Icon(_isObscured? Icons.visibility_off : Icons.visibility),
                      ),
                        enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide.none
                        ),
                        focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide(color: Color(0xFF1877F2), width: 1.5)
                        ),
                        errorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide(color: Color(0xFFEE403D), width: 1.5)
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide(color: Color(0xFFEE403D), width: 1.5)
                        ),
                        errorStyle: TextStyle(
                            color: Color(0xFFEE403D),
                            fontSize: 14
                        )
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.only(right: 20, left: 20),
                  child: SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        _handleLogin();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF1877F2),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: Text(
                        "Login",
                        style: TextStyle(fontFamily: "Inter", fontSize: 20),
                      ),
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.only(top: 24, right: 112, left: 114),
                  child: TextButton(
                    onPressed: () {},
                    child: Text(
                      "Forgotten Password ?",
                      style: TextStyle(color: Color(0xFF898F9C),fontWeight: FontWeight.w500,fontSize: 16),
                    ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.only(
                    top: 224,
                    right: 20,
                    left: 20,
                    bottom: 10,
                  ),
                  child: SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: Color(0xFF1877F2)),
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        foregroundColor: Color(0xFF1877F2),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: Text(
                        "Create Account",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ),
                  ),
                ),
                Image.asset("assets/images/Meta Logo without From.png"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class UserCredentials {
  static Map<String, String> credentials = {
    'user@example.com': 'Password123!',
    'admin@facebook.com': 'Admin2026!',
    'test@test.com': '1234@5678',
  };
}
