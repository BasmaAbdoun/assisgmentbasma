
import 'package:flutter/cupertino.dart';

import '../Models/products-model.dart';
import '../Services/products-services.dart';

class Productprovider extends ChangeNotifier {
  Productmodel? productmodel;

  Future<void> fetchproduct() async {
    try {
      productmodel = await Productservices.getdata();
      notifyListeners();
    } catch (e) {
      print(e);
    }
  }
}