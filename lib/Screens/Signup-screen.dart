import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../Providers/Signup-provider.dart';
import 'Signin-screen.dart';
class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();
    TextEditingController userName = TextEditingController();
    TextEditingController password = TextEditingController();
    TextEditingController email = TextEditingController();
    TextEditingController Phone = TextEditingController();
    return Scaffold(
      appBar: AppBar(title: Text(" SignUp Page "),),
      body: Consumer<Signupprovider>(builder: (context, value, child)
      {
        return  Container(
          child: Padding(
            padding: const EdgeInsets.all(10),
            child:Form(
              key: formKey,
              child: Column(
                children: [
                  TextFormField(
                    decoration: InputDecoration(
                        hintText: "UserName",
                        border: OutlineInputBorder(borderRadius:  BorderRadius.circular(20))
                    ),
                              controller: userName,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your Username';
                }
                return null;
              }
                  ),
                  SizedBox(height: 20,),
                  TextFormField(
                    decoration: InputDecoration(
                        hintText: "Email",
                        border: OutlineInputBorder(borderRadius:  BorderRadius.circular(20))
                    ),
                          controller: email,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your email';
                }
                return null;
              },
                  ),
                  SizedBox(height: 20,),
                  TextFormField(
                    decoration: InputDecoration(
                        hintText: "Password",
                        border: OutlineInputBorder(borderRadius:  BorderRadius.circular(20))
                    ),
                    controller: password,
                    obscureText: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your password';
                      }
                      return null;
                    },
                  ),

                  SizedBox(height: 40,),
                  TextFormField(
                    decoration: InputDecoration(
                      hintText: "phone",
                      border: OutlineInputBorder(borderRadius:  BorderRadius.circular(20)),
                    ),
                    controller: Phone,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your phone number';
                      }
                      return null;
                    },
                  ),

                  SizedBox(height: 40,),

                    OutlinedButton(
                      onPressed: () async {
                        if (formKey.currentState!.validate()) {
                          bool signup = await Provider.of<Signupprovider>(
                              context, listen: false).Signup(
                              userName.text, email.text, password.text,
                              Phone.text);
                          if (signup) {
                            Navigator.push(context, MaterialPageRoute(builder: (
                                context) => Loginscreen()));
                          }
                          ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("Error")));
                        }
                      },
                    child: Text("SignUp"),
                  ),
                ],
              ),
            )

          ),
        );
      },),
    );
  }
}