import 'package:contacts_app/controllers/auth_services.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final formKey = GlobalKey<FormState>();
  TextEditingController _emailController = TextEditingController();
  TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Form(
          key: formKey,
          child: Column(children: [
            SizedBox(
              height: 90,
            ), // SizedBox
            Text(
              "Sign Up",
              style:
                  GoogleFonts.sora(fontSize: 40, fontWeight: FontWeight.w700),
            ), // Text
            SizedBox(
              height: 10,
            ), // SizedBox
            SizedBox(
              width: MediaQuery.of(context).size.width * .9,
              child: TextFormField(
                validator: (value) =>
                    value!.isEmpty ? "Email cannot be empty." : null,
                controller: _emailController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  label: Text("Email"),
                ), // InputDecoration
              ), // TextFormField
            ), // SizedBox
            SizedBox(
              height: 10,
            ), // SizedBox
            SizedBox(
              width: MediaQuery.of(context).size.width * .9,
              child: TextFormField(
                validator: (value) => value!.length < 8
                    ? "Password should have atleast 8 characters."
                    : null,
                controller: _passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  label: Text("Password"),
                ), // InputDecoration
              ), // TextFormField
            ), // SizedBox
            SizedBox(
              height: 10,
            ), // SizedBox
            SizedBox(
              height: 65,
              width: MediaQuery.of(context).size.width * .9,
              child: ElevatedButton(
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    AuthService()
                        .createAccountWithEmail(
                            _emailController.text, _passwordController.text)
                        .then((value) {
                      if (!mounted) return;
                      if (value == "Account Created") {
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Account Created")));
                        Navigator.pushReplacementNamed(context, "/home");
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                          content: Text(
                            value,
                            style: TextStyle(color: Colors.white),
                          ), // Text
                          backgroundColor: Colors.red.shade400,
                        )); // SnackBar
                      }
                    });
                  }
                },
                child: Text(
                  "Sign Up",
                  style: TextStyle(fontSize: 16),
                ), // Text
              ), // ElevatedButton
            ), // SizedBox
            SizedBox(
              height: 10,
            ), // SizedBox
            SizedBox(
              height: 65,
              width: MediaQuery.of(context).size.width * .9,
              child: OutlinedButton(
                onPressed: () {
                  AuthService().continueWithGoogle().then((value) {
                    if (!mounted) return;
                    if (value == "Google Login Successful") {
                      ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Google Login Successful")));
                      Navigator.pushReplacementNamed(context, "/home");
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content: Text(
                          value,
                          style: TextStyle(color: Colors.white),
                        ), // Text
                        backgroundColor: Colors.red.shade400,
                      )); // SnackBar
                    }
                  }).catchError((e) {
                    print('Test dsg&sv: ${e.toString()}');
                    return e.toString();
                  });
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      "assets/images/google.png",
                      height: 30,
                      width: 30,
                    ), // Image.asset
                    SizedBox(
                      width: 10,
                    ), // SizedBox
                    Text(
                      "Continue with Google",
                      style: TextStyle(fontSize: 16),
                    ) // Text
                  ],
                ), // Row
              ), // OutlinedButton
            ), // SizedBox
            SizedBox(
              height: 10,
            ), // SizedBox
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Already have and account?"),
                TextButton(
                  onPressed: () {
                    Navigator.pushNamed(context, "/login");
                  },
                  child: Text("Login"),
                ), // TextButton
              ],
            ), // Row
          ]), // Column
        ), // Form
      ), // SingleChildScrollView
    ); // Scaffold
  }
}
