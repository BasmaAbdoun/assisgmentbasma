import 'package:assisgmentbasma/Models/RegesterModel.dart';
import 'package:dio/dio.dart';

class Signupservices
{
  static Dio dio = Dio();
  static addData( String name,  int  phone , String email , String pass)async
  {
    try{
      Response response = await dio.post('https://student.valuxapps.com/api/register' , data: {"name":name,"email":email ,"phone":phone ,"Password":pass});
      if(response.data['status']==true)
      {
        print(response.data);
        return Regestermodel.fromtoken(response.data);
      }
    }
    catch(e)
    {
      throw Exception("Server Error $e");
    }
  }
}