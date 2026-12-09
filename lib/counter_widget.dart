import 'package:flutter/material.dart';

class CounterWidget extends StatefulWidget {
  const CounterWidget({super.key});
  @override
  State<CounterWidget> createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  int _angka = 0;
  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Text('$_angka', key: const Key('counter'), style: const TextStyle(fontSize: 32)),
      ElevatedButton(
        key: const Key('plus'),
        onPressed: () => setState(() => _angka++),
        child: const Text('+'),
      ),
    ]);
  }
}