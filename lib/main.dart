import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:kodein_note_app/screens/splash_screen.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  if(kIsWeb) {
    databaseFactory = databaseFactoryFfiWeb; }
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        useMaterial3: true,
        fontFamily: 'Nunito',
      ),
      title: 'Kodein Notes',
      home: const SplashScreen(
      ),
    );
  }
}
