import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'modules/home/home_view.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: true,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        scaffoldBackgroundColor: Colors.white,
        useMaterial3: true,
        primaryColor: Colors.pink,
        secondaryHeaderColor: Colors.green,
        textTheme: GoogleFonts.latoTextTheme(),
      ),
      home: const SafeArea(
        bottom: false,
        top: false,
        child: HomeView(),
      ),
    );
  }
}



// tipo de retorno + nome da classe + parametros que ela recebe 
// widget - build - (Contexto)
