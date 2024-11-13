import 'package:assisgmentbasma/Models/products-model.dart';
import 'package:dio/dio.dart';

class Productservices {
  static Dio dio = Dio();

  static Future<Productmodel> getdata() async {
    try {
      Response response = await dio.get("https://student.valuxapps.com/api/home");

      if (response.statusCode == 200) {
        return Productmodel.fromjson(response.data);
      }
      else {
        throw Exception("There is error in fetching data");
      }
    }
    catch (e) {
      throw Exception("Please try again: $e");
    }
  }
}//Dinaahh
//basmaaaa
//Hello