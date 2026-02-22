import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TempConverterPage(),
    );
  }
}

class TempConverterPage extends StatefulWidget {
  const TempConverterPage({super.key});

  @override
  State<TempConverterPage> createState() => _TempConverterPageState();
}

class _TempConverterPageState extends State<TempConverterPage> {
  final TextEditingController tempController = TextEditingController();

  String selectedConversion = 'Celsius to Fahrenheit';
  String result = '';

  void convertTemperature() {
    if (tempController.text.isEmpty) return;

    try {
      double value = double.parse(tempController.text);
      double convertedValue;

      if (selectedConversion == 'Celsius to Fahrenheit') {
        convertedValue = (value * 9 / 5) + 32;
        result = '${convertedValue.toStringAsFixed(2)} °F';
      } else {
        convertedValue = (value - 32) * 5 / 9;
        result = '${convertedValue.toStringAsFixed(2)} °C';
      }

      setState(() {});
    } catch (e) {
      return;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Temperature Converter',
          style: TextStyle(
            fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.orange,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Enter Temperature',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),

              TextField(
                controller: tempController,
                keyboardType: TextInputType.numberWithOptions(),
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Temperature',
                ),
              ),

              const SizedBox(height: 20),

              DropdownButtonFormField<String>(
                initialValue: selectedConversion,
                items: const [
                  DropdownMenuItem(
                    value: 'Celsius to Fahrenheit',
                    child: Text('Celsius → Fahrenheit'),
                  ),
                  DropdownMenuItem(
                    value: 'Fahrenheit to Celsius',
                    child: Text('Fahrenheit → Celsius'),
                  ),
                ],
                onChanged: (value) {
                  setState(() {
                    selectedConversion = value!;
                  });
                },
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Conversion Type',
                ),
              ),

              const SizedBox(height: 20),

              TextButton(
                onPressed: () {
                  FocusScope.of(context).unfocus();
                  convertTemperature();
                },
                style: TextButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text(
                  'Convert',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),

              const SizedBox(height: 20),

              if (result.isNotEmpty)
                Text(
                  'Result: $result',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}