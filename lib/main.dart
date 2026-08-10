import 'package:calculator/Modal/thememodel.dart';

import 'package:calculator/ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:provider/provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
DeviceOrientation.portraitUp
  ]).then((_){
 runApp(const MyApp());
  });
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  @override
  Widget build(BuildContext context) {
    return MultiProvider(providers: [
      ChangeNotifierProvider(create: (_)=>ThemeModel())
    ],
    child: Consumer<ThemeModel>(builder: (context,value,child){
      return  MaterialApp(
      debugShowCheckedModeBanner: false,
    theme: value.defaultTheme,
      home:CalcuPage());
    }),);

  }}

