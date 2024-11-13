import 'package:assisgmentbasma/Providers/Signin-Provider.dart';
import 'package:assisgmentbasma/Providers/Signup-provider.dart';
import 'package:assisgmentbasma/Providers/products-provider.dart';
import 'package:assisgmentbasma/Screens/Signin-screen.dart';
import 'package:assisgmentbasma/Screens/Signup-screen.dart';
import 'package:assisgmentbasma/Screens/products-screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
     providers: [
       ChangeNotifierProvider(
           create: (context)=>Signupprovider()),

       ChangeNotifierProvider(
           create: (context)=>Loginprovider()),
       ChangeNotifierProvider(
           create: (context)=>Productprovider()),

     ],

      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: ProductScreen(),
      ),
    );
  }
}
