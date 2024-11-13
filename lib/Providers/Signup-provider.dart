import 'package:assisgmentbasma/Services/Signup-services.dart';
import 'package:flutter/cupertino.dart';

import '../Models/RegesterModel.dart';

class Signupprovider extends ChangeNotifier
{
  Regestermodel?regestiermodel;
  Future<bool>Signup(name ,phone,email , pass)async{
    try
    {
      await Signupservices.addData(name, phone, email, pass);
      notifyListeners();
      return true;
    }
    catch(e)
    {
      throw Exception("There is an Error");
    }
  }
}