import 'package:flutter/material.dart';

void main() => runApp(const CalculatorApp());

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});
  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _display = '0';
  double? _first;
  String? _operator;
  bool _shouldReset = false;

  void _onDigit(String digit) {
    setState(() {
      if (_display == '0' || _shouldReset) {
        _display = digit;
        _shouldReset = false;
      } else {
        _display += digit;
      }
    });
  }

  void _onOperator(String op) {
    setState(() {
      _first = double.tryParse(_display);
      _operator = op;
      _shouldReset = true;
    });
  }

  void _onEquals() {
    if (_first == null || _operator == null) return;
    final second = double.tryParse(_display) ?? 0;
    double result;
    switch (_operator) {
      case '+': result = _first! + second; break;
      case '-': result = _first! - second; break;
      case '*': result = _first! * second; break;
      case '/': result = second == 0 ? double.nan : _first! / second; break;
      default: result = second;
    }
    setState(() {
      _display = result.toString();
      _operator = null;
      _first = null;
      _shouldReset = true;
    });
  }

  void _onClear() {
    setState(() {
      _display = '0';
      _first = null;
      _operator = null;
    });
  }

  Widget _button(String label, {VoidCallback? onTap, Color? color}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            padding: const EdgeInsets.symmetric(vertical: 20),
          ),
          onPressed: onTap ?? () => _onDigit(label),
          child: Text(label, style: const TextStyle(fontSize: 20)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calculator')),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            alignment: Alignment.centerRight,
            child: Text(_display, style: const TextStyle(fontSize: 48)),
          ),
          const Spacer(),
          Row(children: [_button('7'), _button('8'), _button('9'), _button('/', onTap: () => _onOperator('/'), color: Colors.indigo[100])]),
          Row(children: [_button('4'), _button('5'), _button('6'), _button('*', onTap: () => _onOperator('*'), color: Colors.indigo[100])]),
          Row(children: [_button('1'), _button('2'), _button('3'), _button('-', onTap: () => _onOperator('-'), color: Colors.indigo[100])]),
          Row(children: [_button('C', onTap: _onClear, color: Colors.red[100]), _button('0'), _button('=', onTap: _onEquals, color: Colors.green[100]), _button('+', onTap: () => _onOperator('+'), color: Colors.indigo[100])]),
        ],
      ),
    );
  }
}
