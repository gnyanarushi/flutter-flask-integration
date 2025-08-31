import 'dart:developer';

import 'package:http/http.dart' as http;

class ConverterRepo {

  static  characterToNumber(String value) async{
    print(value);
      String url = 'http://127.0.0.1:5000/api/char?query=$value';

      http.Response response = await  http.get(Uri.parse(url));
      return response.body;
  }
  static numberToCharacter(String value ) async{
    print(value);
      String url = 'http://127.0.0.1:5000/api/num?query=$value';

      http.Response response = await  http.get(Uri.parse(url));
      return response.body;
  }
  
}