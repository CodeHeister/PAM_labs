import 'package:flutter/material.dart';
import 'dart:math' as math;

void main() => runApp(AngleConverterApp());

enum ConversionType { degreesToRadians, radiansToDegrees }

class AngleConverterApp extends StatelessWidget {
  const AngleConverterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Conversie unghiuri',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: AngleConverterPage(),
    );
  }
}

class AngleConverterPage extends StatefulWidget {
  const AngleConverterPage({super.key});

  @override
  _AngleConverterPageState createState() => _AngleConverterPageState();
}

class _AngleConverterPageState extends State<AngleConverterPage> {
  final TextEditingController _controller = TextEditingController();
  ConversionType _conversion = ConversionType.degreesToRadians;
  String _result = '';

  void _convert() {
    final input = double.tryParse(_controller.text);
    if (input == null) {
      setState(() => _result = 'Introduceți o valoare validă!');
      return;
    }

    double output;
    if (_conversion == ConversionType.degreesToRadians) {
      output = input * math.pi / 180;
      _result = '${output.toStringAsFixed(4)} rad';
    } else {
      output = input * 180 / math.pi;
      _result = '${output.toStringAsFixed(4)}°';
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Conversie unghiuri')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Valoarea unghiului',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            Column(
              children: [
                ListTile(
                  title: const Text('Grade → Radiani'),
                  leading: Radio<ConversionType>(
                    value: ConversionType.degreesToRadians,
                    groupValue: _conversion,
                    onChanged: (value) =>
                        setState(() => _conversion = value!),
                  ),
                ),
                ListTile(
                  title: const Text('Radiani → Grade'),
                  leading: Radio<ConversionType>(
                    value: ConversionType.radiansToDegrees,
                    groupValue: _conversion,
                    onChanged: (value) =>
                        setState(() => _conversion = value!),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _convert,
              child: const Text('Convertește'),
            ),
            const SizedBox(height: 30),
            Text(
              _result,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
