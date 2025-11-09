import 'package:flutter/material.dart';

import 'ButtonHelper.dart';

class HomeScreen extends StatefulWidget {
  final bool isDark;
  final VoidCallback toggleTheme;

  const HomeScreen({
    super.key,
    required this.isDark,
    required this.toggleTheme,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _output = '0';
  String _input = '';
  String _ope = '';
  double num1 = 0;
  double num2 = 0;

  void buttonPress(String value) {
    setState(() {
      // All Clear (AC)
      if (value == 'AC') {
        _output = '0';
        _input = '';
        _ope = '';
        num1 = 0;
        num2 = 0;
        return;
      }

      // Clear last (C)
      if (value == 'C') {
        if (_input.isNotEmpty) {
          _input = _input.substring(0, _input.length - 1);
          _output = _input.isEmpty ? '0' : _input;
        }
        return;
      }

      // Equals (=)
      if (value == '=') {
        if (_ope.isNotEmpty && _input.isNotEmpty) {
          num2 = double.tryParse(_input) ?? 0;

          switch (_ope) {
            case '+':
              _output = (num1 + num2).toString();
              break;
            case '-':
              _output = (num1 - num2).toString();
              break;
            case '*':
              _output = (num1 * num2).toString();
              break;
            case '/':
              _output = num2 != 0 ? (num1 / num2).toString() : 'Error';
              break;
            case '%':
              _output = (num1 * num2 / 100).toString();
              break;
          }

          _input = _output;
          _ope = '';
        }
        return;
      }

      // Operators
      if (['+', '-', '*', '/', '%'].contains(value)) {
        if (_input.isEmpty) return;
        num1 = double.tryParse(_input) ?? 0;
        _ope = value;
        _input = '';
        return;
      }

      // Decimal point
      if (value == '.') {
        if (!_input.contains('.')) {
          if (_input.isEmpty) {
            _input = '0.';
          } else {
            _input += '.';
          }
        }
        _output = _input;
        return;
      }

      // Numbers
      if (_input == '0' && value != '.') {
        _input = value;
      } else {
        _input += value;
      }

      _output = _input;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculator'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(widget.isDark ? Icons.light_mode : Icons.dark_mode),
            onPressed: widget.toggleTheme,
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Display Screen
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(20),
                alignment: Alignment.bottomRight,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '$_num1 $_ope $_input',
                      style: const TextStyle(fontSize: 24, color: Colors.grey),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      _output,
                      style: const TextStyle(
                          fontSize: 48, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ),

            // Buttons layout
            Row(
              children: [
                ButtonHelper(
                    text: 'AC',
                    color: Colors.redAccent,
                    onpass: () => buttonPress('AC')),
                ButtonHelper(
                    text: 'C',
                    color: Colors.orangeAccent,
                    onpass: () => buttonPress('C')),
                ButtonHelper(
                    text: '%',
                    color: Colors.blueAccent,
                    onpass: () => buttonPress('%')),
                ButtonHelper(
                    text: '/',
                    color: Colors.blueAccent,
                    onpass: () => buttonPress('/')),
              ],
            ),
            Row(
              children: [
                ButtonHelper(text: '7', onpass: () => buttonPress('7')),
                ButtonHelper(text: '8', onpass: () => buttonPress('8')),
                ButtonHelper(text: '9', onpass: () => buttonPress('9')),
                ButtonHelper(
                    text: '*',
                    color: Colors.blueAccent,
                    onpass: () => buttonPress('*')),
              ],
            ),
            Row(
              children: [
                ButtonHelper(text: '4', onpass: () => buttonPress('4')),
                ButtonHelper(text: '5', onpass: () => buttonPress('5')),
                ButtonHelper(text: '6', onpass: () => buttonPress('6')),
                ButtonHelper(
                    text: '-',
                    color: Colors.blueAccent,
                    onpass: () => buttonPress('-')),
              ],
            ),
            Row(
              children: [
                ButtonHelper(text: '1', onpass: () => buttonPress('1')),
                ButtonHelper(text: '2', onpass: () => buttonPress('2')),
                ButtonHelper(text: '3', onpass: () => buttonPress('3')),
                ButtonHelper(
                    text: '+',
                    color: Colors.blueAccent,
                    onpass: () => buttonPress('+')),
              ],
            ),
            Row(
              children: [
                ButtonHelper(text: '0', onpass: () => buttonPress('0')),
                ButtonHelper(text: '.', onpass: () => buttonPress('.')),
                ButtonHelper(
                    text: '=',
                    color: Colors.green,
                    onpass: () => buttonPress('=')),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String get _num1 => num1 == 0 ? '' : num1.toString();
}
