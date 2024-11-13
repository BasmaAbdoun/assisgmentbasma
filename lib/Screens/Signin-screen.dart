import 'package:assisgmentbasma/Providers/Signin-Provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'products-screen.dart';

class Loginscreen extends StatelessWidget {
  const Loginscreen({super.key});

  @override
  Widget build(BuildContext context) {
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();
    TextEditingController email = TextEditingController();
    TextEditingController pass = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: Text(" Signin Page ",style: TextStyle(fontSize: 40 , fontWeight: FontWeight.bold),),),
      body: Consumer<Loginprovider>(builder: (context, value, child) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: formKey,
            child: Column(
              children: [
                CircleAvatar(
                  child: Image.network("https://th.bing.com/th/id/OIP.Ag3L6xTZW6rxy10XpD1eAwHaHP?rs=1&pid=ImgDetMain",width: 10000, ),
                ),
                SizedBox(height: 100,),
                TextFormField(
                  decoration: InputDecoration(
                    hintText: "Email",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20,),

                    ),
                  ),
                  controller: email,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your email';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 40),
                TextFormField(
                  decoration: InputDecoration(
                    hintText: "Password",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  controller: pass,
                  obscureText: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your password';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),
                OutlinedButton(
                  onPressed: () async {
                    if (formKey.currentState!.validate()) {
                      bool loginSuccess = await Provider.of<Loginprovider>(context, listen: true).Login(email.text, pass.text);
                      if (loginSuccess) {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => ProductScreen()));
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Login failed")));
                      }
                    }
                  },
                  child: Text("Login"),

                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}