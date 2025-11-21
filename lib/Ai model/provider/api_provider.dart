import 'package:flutter/material.dart';

import '../service/api_service.dart';

class ChatProvider with ChangeNotifier {
  final ApiService api = ApiService();

  bool isLoading = false;
  String responseText = "";

  Future<void> fetchResponse(String input) async {
    isLoading = true;
    notifyListeners();

    responseText = await api.getOpenRouterResponse(input);

    isLoading = false;
    notifyListeners();
  }
}
