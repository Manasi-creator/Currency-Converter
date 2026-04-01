//import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
//import 'package:currency_converter/currency_converter_page_material.dart';
import 'package:currency_converter/currency_converter_page_cupertino.dart';

void main() {
  runApp(const MyApp());
}

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(home: CurrencyConverterPage());
//   }
// }

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(
      home: CurrencyConverterCupertinoPage()
    );
  }
}
