import 'package:flutter/material.dart';

class CurrencyConverterPage extends StatefulWidget {
  const CurrencyConverterPage({super.key});

  @override
  State<CurrencyConverterPage> createState() => _CurrencyConverterPageState();
}

class _CurrencyConverterPageState extends State<CurrencyConverterPage> {
  double result = 0;
  final TextEditingController textEditingController = TextEditingController();

  @override
  Widget build(BuildContext context) {

    final border = OutlineInputBorder(
      borderSide: BorderSide(color: Colors.pink, width: 5),
      borderRadius: BorderRadius.circular(100),
    );

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 202, 145, 212),

      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 227, 68, 255),
        centerTitle: true,
        title: const Text(
          'Currency Converter App',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight(30)),
        ),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'INR $result',
              style: const TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(237, 0, 0, 0),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(14.0),
              child: TextField(
                controller: textEditingController,
                style: TextStyle(color: Colors.black),

                decoration: InputDecoration(
                  hintText: "Enter amount in USD ",
                  hintStyle: TextStyle(color: Colors.black),

                  prefixIcon: Icon(
                    Icons.monetization_on_outlined,
                    color: Colors.black,
                  ),
                  filled: true,
                  fillColor: Color.fromARGB(255, 240, 219, 226),

                  enabledBorder: border,
                  focusedBorder: border,
                ),
                keyboardType: TextInputType.numberWithOptions(decimal: true),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(14.0),
              child: ElevatedButton(
                onPressed: () {
                  setState(() {
                    result = double.parse(textEditingController.text) * 93.20;
                  });
                },
                style: ButtonStyle(
                  elevation: WidgetStatePropertyAll(20),
                  backgroundColor: WidgetStatePropertyAll(
                    Color.fromARGB(255, 255, 219, 231),
                  ),
                  fixedSize: WidgetStatePropertyAll(Size(double.infinity, 40)),
                  shape: WidgetStatePropertyAll(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
                child: const Text(
                  'Convert',
                  style: TextStyle(color: Colors.black),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
