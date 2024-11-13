import 'package:assisgmentbasma/Services/Signin-services.dart';
import 'package:flutter/cupertino.dart';
import '../Models/RegesterModel.dart';

class Loginprovider extends ChangeNotifier
{
  Regestermodel?regestiermodel;
  Future<bool>Login(email , pass)async{
    try
    {
      await Loginservices.addData(email, pass);
      notifyListeners();
      return true;
    }
    catch(e)
    {
      throw Exception("There is an Error");
    }

  }
}