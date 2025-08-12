import 'package:flutter/material.dart';
import 'package:pokaktechnologiestask/view/loginpage.dart';
import 'package:provider/provider.dart';

import 'controller/product_provider.dart';

void main() {
  runApp(MultiProvider(providers: [

    ChangeNotifierProvider(create: (_)=>ProductProvider()),

  ],
      child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Api Demo',

        home: LoginScreen()
    );
  }
}

