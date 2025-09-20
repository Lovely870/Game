import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:trenz/modal/trenz_modal.dart';

Future<TrenzModal?>fetchTrenzData()async{
  try {
    final uri=Uri.parse("https://sn.storyofindians.com/api/trenz-shoes");
    final response=await http.post(uri);
    if(response.statusCode==200){
      final json=jsonDecode(response.body);
      return TrenzModal.fromJson(json);
    }
    else{
      print("error ${response.body}");
      return null;
    }
  }  catch (e) {
   print("Error");
   return null;
  }
}