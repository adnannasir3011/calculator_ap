import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Simple Calculator',
      home: CalculatorPage(),
    );
  }
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final firstController = TextEditingController();
  final secondController = TextEditingController();
  String result = 'Result: ';

  void calculate(String op) {
    final a = double.tryParse(firstController.text);
    final b = double.tryParse(secondController.text);

    if (a == null || b == null) {
      setState(() => result = 'Please enter both numbers');
      return;
    }

    double answer;
    switch (op) {
      case '+':
        answer = a + c;
        break;
      case '-':
        answer = a - b;
        break;
      case '×':
        answer = a * b;
        break;
      default: // '÷'
        if (b == 0) {
          setState(() => result = 'Cannot divide by zero');
          return;
        }
        answer = a / b;
    }

    // 4.0 ko 4 dikhane ke liye
    final text = answer % 1 == 0 ? answer.toInt().toString() : answer.toString();
    setState(() => result = 'Result: $text');
  }

  @override
  void dispose() {
    firstController.dispose();
    secondController.dispose();
    super.dispose();
  }

  Widget opButton(String op) {
    return ElevatedButton(
      onPressed: () => calculate(op),
      child: Text(op, style: const TextStyle(fontSize: 22)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Simple Calculator')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(result, style: const TextStyle(fontSize: 28)),
            const SizedBox(height: 20),
            TextField(
              key: const Key('first'),
              controller: firstController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'First number'),
            ),
            TextField(
              key: const Key('second'),
              controller: secondController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Second number'),
            ),
            const SizedBox(height: 20),
            Wrap(
              spacing: 10,
              children: [opButton('+'), opButton('-'), opButton('×'), opButton('÷')],
            ),
          ],
        ),
      ),
    );
  }
}