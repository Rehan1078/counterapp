

import 'dart:convert';

import 'package:counterapp/Api/Api_URl/api_url.dart';
import 'package:counterapp/Api/model/meme_model.dart';
import 'package:http/http.dart' as http;

class MemeService{

  static Future<List<MemeModel>?> fetchmemes()async{
    final url = Uri.parse(API_URL);
    try{
      final response = await http.get(url);
      if(response.statusCode == 200){
        final data = json.decode(response.body);
        final memes = (data['memes'] as List).map((meme) => MemeModel.fromJson(meme)).toList();
        return memes;
      }else{
        throw "exceptiomn";
      }
    }catch(e){
      print('$e');
    }
  }

  // static Future<List<MemeModel>> postmeme() async{
  //
  //   return null;
  // }



}