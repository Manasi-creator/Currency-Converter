import 'package:flutter/material.dart';

class CurrencyConverterPage extends StatelessWidget {
  const CurrencyConverterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderSide: BorderSide(color: Colors.pink, width: 5),
      borderRadius: BorderRadius.circular(100),
    );

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 202, 145, 212),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Currency Converter App',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(237, 0, 0, 0),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(14.0),
              child: TextField(
                style: TextStyle(color: Colors.black),

                decoration: InputDecoration(
                  hintText: "Enter amount in INR ",
                  hintStyle: TextStyle(color: Colors.black),

                  prefixIcon: Icon(Icons.currency_rupee, color: Colors.black),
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
                    debugPrint('Button Clicked');
                },
                style : ButtonStyle(
                  elevation : WidgetStatePropertyAll(20),
                  backgroundColor : WidgetStatePropertyAll(
                    Color.fromARGB(255, 255, 219, 231)
                  ),
                  fixedSize : WidgetStatePropertyAll(
                    Size(double.infinity, 40),
                  ),
                  shape : WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius : BorderRadius.circular(20)))
                ), 
                child: const Text('Convert', style: TextStyle(color: Colors.black)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
