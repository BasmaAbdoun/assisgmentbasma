import 'package:assisgmentbasma/Models/RegesterModel.dart';
import 'package:dio/dio.dart';

class Loginservices
{
  static Dio dio = Dio();
  static addData(String email , String pass)async
  {
     try{
       Response response = await dio.post('https://student.valuxapps.com/api/login' , data: {"email":email , "Password":pass});
       if(response.data['status']==true)
         {
           return Regestermodel.fromtoken(response.data);
         }
     }
     catch(e)
    {
      throw Exception("Server Error $e");
    }
  }
}