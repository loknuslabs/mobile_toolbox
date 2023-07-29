import 'package:client/view/layouts/app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class VigenerePage extends ConsumerWidget {
  VigenerePage({Key? key}) : super(key: key);

  final String _selectedMode = 'Encrypt';
  TextEditingController _inputController1 = TextEditingController();
  TextEditingController _inputController2 = TextEditingController();

  void _onActionButtonPressed() {
    String input1 = _inputController1.text;
    String input2 = _inputController2.text;

    // Perform encryption or decryption based on _selectedMode and input values
    // Add your encryption/decryption logic here

    // For example, just printing the values for demonstration purposes:
    print('Selected Mode: $_selectedMode');
    print('Input 1: $input1');
    print('Input 2: $input2');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: const CustNavBar(title: 'Vigenere',),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {}, //=> _onModeChanged('Encrypt'),
                  style: ElevatedButton.styleFrom(
                    primary:
                    _selectedMode == 'Encrypt' ? Colors.blue : Colors.grey,
                  ),
                  child: const Text('Encrypt'),
                ),
                ElevatedButton(
                  onPressed: () {}, //=> _onModeChanged('Decrypt'),
                  style: ElevatedButton.styleFrom(
                    primary:
                    _selectedMode == 'Decrypt' ? Colors.blue : Colors.grey,
                  ),
                  child: const Text('Decrypt'),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const TextField(
              decoration: InputDecoration(
                labelText: 'Input 1',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            const TextField(
              decoration: InputDecoration(
                labelText: 'Input 2',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {},
              child: const Text('Submit'),
            ),
          ],
        ),
      ),
    );
  }
}
