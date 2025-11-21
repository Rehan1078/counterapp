import 'package:counterapp/Ai%20model/provider/api_provider.dart';
import 'package:counterapp/Ai%20model/view/api_page.dart';
import 'package:counterapp/Api/provider/meme_provider.dart';
import 'package:counterapp/Api/view/meme_page.dart';
import 'package:counterapp/Counter/counterprovider.dart';
import 'package:counterapp/Counter/mainpage.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'Calculator/providers/calculatorprovider.dart';

void main() {
  runApp(
       MultiProvider(
         providers: [
           ChangeNotifierProvider(create: (_)=> CounterProvider()),
           ChangeNotifierProvider(create: (_)=> Calculatorprovider()),
           ChangeNotifierProvider(create: (_)=> MemeProvider()),
           ChangeNotifierProvider(create: (_)=> ChatProvider()),
         ],
           child: const MyApp()
       )
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: 'Flutter Demo',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.black),
        ),
        home: ChatScreen(),
    );
  }
}


