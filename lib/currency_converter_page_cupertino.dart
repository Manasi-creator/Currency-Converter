import 'package:flutter/cupertino.dart';

class CurrencyConverterCupertinoPage extends StatefulWidget {
  const CurrencyConverterCupertinoPage({super.key});

  @override
  State<CurrencyConverterCupertinoPage> createState() =>
      _CurrencyConverterCupertinoPageState();
}

class _CurrencyConverterCupertinoPageState
    extends State<CurrencyConverterCupertinoPage> {
  double result = 0;
  final TextEditingController textEditingController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: const Color.fromARGB(255, 202, 145, 212),
      navigationBar: CupertinoNavigationBar(
        backgroundColor: const Color.fromARGB(255, 227, 68, 255),
        middle: const Text(
          'Currency Converter App',
          style: TextStyle(
            color: CupertinoColors.black,
            fontWeight: FontWeight.w300,
          ),
        ),
      ),
      child: Center(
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
              child: CupertinoTextField(
                controller: textEditingController,
                style: const TextStyle(color: CupertinoColors.black),
                placeholder: 'Enter amount in USD ',
                placeholderStyle: const TextStyle(color: CupertinoColors.black),
                prefix: const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Icon(
                    CupertinoIcons.money_dollar,
                    color: CupertinoColors.black,
                  ),
                ),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 240, 219, 226),
                  border: Border.all(
                    color: CupertinoColors.systemPink,
                    width: 5,
                  ),
                  borderRadius: BorderRadius.circular(100),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(14.0),
              child: CupertinoButton(
                onPressed: () {
                  setState(() {
                    result = double.parse(textEditingController.text) * 93.20;
                  });
                },
                color: const Color.fromARGB(255, 255, 219, 231),
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  width: double.infinity,
                  height: 40,
                  alignment: Alignment.center,
                  child: const Text(
                    'Convert',
                    style: TextStyle(color: CupertinoColors.black),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
