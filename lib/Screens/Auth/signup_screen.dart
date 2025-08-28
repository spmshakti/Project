import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:libralink/Screens/Auth/login_screen.dart';
import 'package:libralink/home_screen.dart';
import 'package:libralink/profile.dart';
import 'package:libralink/DB-models/user.dart' as model;
import '../../routes/mapping.dart';
class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});
  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final usernameController = TextEditingController();
  final cpasswordController = TextEditingController();
  final String allowedDomain = "nitp.ac.in";
  bool isChecked = false;

  Future<void> _signUp() async {
    if (passwordController.text != cpasswordController.text) {
      showToast("Both passwords should be the same");
      return;
    }

    try {
      UserCredential userCredential =
          await _auth.createUserWithEmailAndPassword(
        email: emailController.text,
        password: passwordController.text,
      );

      if (userCredential.user != null &&
          userCredential.user!.email!.endsWith("@" + allowedDomain)) {
        String name = usernameController.text;
        showToast("$name Signed Up Successfully");
        Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (_) => const HomePage()));
      } else {
        await userCredential.user!.delete();
        _showErrorDialog("Please use an email from $allowedDomain. or use an email that ends with @nitp.ac.in for testing");
        return;
      }

      model.user user = model.user(
        username: usernameController.text,
        uid: userCredential.user!.uid,
        name: "",
        contact: "",
        roll: "",
        email: emailController.text,
        IdURL: "",
        profileURL: "",
      );

      await _firestore.collection("user").doc(userCredential.user!.uid).set(user.tojson());
    } catch (e) {
      _showErrorDialog("Error during sign-up: $e");
    }
  }

  void _showErrorDialog(String errorMessage) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Error"),
        content: Text(errorMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          )
        ],
      ),
    );
  }

  void showToast(String message) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 1,
      backgroundColor: Colors.black,
      textColor: Colors.white,
      fontSize: 16.0,
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    usernameController.dispose();
    cpasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    // final inputWidth = width * 0.85;

    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: SizedBox(
            height: height,
            child: Stack(
              children: [
                Container(
                  width: width,
                  height: height,
                  color: Colors.white,
                ),
                Container(
                  height: height * 0.32,
                  width: width,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/bg.png'),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.only(
                      left: width * 0.08,
                      top: width * 0.1,
                    ),
                    child: Image.asset('assets/images/logo.png'),
                  ),
                ),
             Positioned(
  bottom: 0,
  left: 0,
  right: 0,
  child: Center(
    child: ConstrainedBox(
      constraints: BoxConstraints(
        maxWidth: width, // Limit form width on large screens
      ),
      child: Card(
        margin: EdgeInsets.zero,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(45),
            topRight: Radius.circular(45),
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.05, // responsive horizontal padding
            vertical: height * 0.04,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'CREATE ACCOUNT',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: height * 0.03),
                buildTextField(usernameController, 'Username'),
                SizedBox(height: height * 0.02),
                buildTextField(emailController, 'NITP Official Email'),
                SizedBox(height: height * 0.02),
                buildTextField(passwordController, 'Password', obscure: !isChecked),
                SizedBox(height: height * 0.02),
                buildTextField(cpasswordController, 'Confirm Password', obscure: !isChecked),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Row(
                    children: [
                      Checkbox(
                        value: isChecked,
                        onChanged: (val) {
                          setState(() {
                            isChecked = val!;
                          });
                        },
                      ),
                      const Text('Show Password')
                    ],
                  ),
                ),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _signUp,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1E293B),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: EdgeInsets.symmetric(vertical: height * 0.018),
                    ),
                    child: const Text(
                      'Sign up',
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ),
                SizedBox(height: height * 0.015),
                RichText(
                  text: TextSpan(
                    children: [
                      const TextSpan(
                        text: 'Already have an account? ',
                        style: TextStyle(color: Colors.grey, fontSize: 15),
                      ),
                      TextSpan(
                        text: 'Log In',
                        style: const TextStyle(
                          color: Color(0xFF0F172A),
                          fontSize: 15,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (_) => const LoginScreen()),
                            );
                          },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  ),
)

             
             
             
             
             
             
             
             
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildTextField(TextEditingController controller, String label,
      {bool obscure = false}) {
    return SizedBox(
      width: double.infinity,
      child: TextField(
        controller: controller,
        obscureText: obscure,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: Colors.grey.shade600),
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.black87),
            borderRadius: BorderRadius.circular(30),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Color(0xFF0A043C)),
            borderRadius: BorderRadius.circular(30),
          ),
        ),
      ),
    );
  }
}
