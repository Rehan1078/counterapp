
import 'package:flutter/foundation.dart';
import 'package:provider/provider.dart';

class CounterProvider extends ChangeNotifier{
  int value ;

  CounterProvider({
    this.value = 0
  });

  void increment(){
    value ++;
    notifyListeners();
  }

  void decrement(){
    value --;
    notifyListeners();
  }


}