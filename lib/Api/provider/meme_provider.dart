import 'package:counterapp/Api/service/meme_service.dart';
import 'package:flutter/foundation.dart';

import '../model/meme_model.dart';

class MemeProvider extends ChangeNotifier{


  bool isLoading = false;
  List<MemeModel> memes = [];

  Future<void> loadmemes() async {
    isLoading = true;
    notifyListeners();

    final data  = await MemeService.fetchmemes();
    if(data!= null){
      memes=data.toList();
    }

    isLoading = false;
    notifyListeners();

  }
}