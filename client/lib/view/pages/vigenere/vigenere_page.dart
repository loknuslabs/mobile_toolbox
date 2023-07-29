import 'package:client/control/provider/providers.dart';
import 'package:client/view/layouts/app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

const orange = Color(0xfffdae38);

class VigenerePage extends ConsumerWidget {
  const VigenerePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedMode = ref.watch(vigenereMode);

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
                  onPressed: () {
                    ref.read(vigenereMode.notifier).state = 'Encrypt';
                  }, //=> _onModeChanged('Encrypt'),
                  style: ElevatedButton.styleFrom(
                      primary: orange
                  ),
                  child: const Text('Encrypt'),
                ),
                ElevatedButton(
                  onPressed: () {
                    ref.read(vigenereMode.notifier).state = 'Decrypt';
                  }, //=> _onModeChanged('Decrypt'),
                  style: ElevatedButton.styleFrom(
                    primary: orange
                  ),
                  child: const Text('Decrypt'),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const TextField(
              decoration: InputDecoration(
                labelText: 'KEY',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              decoration: InputDecoration(
                labelText: 'TEXT TO ${selectedMode.toUpperCase()}',
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
              },
              style: ElevatedButton.styleFrom(
                  primary: orange
              ),
              child: Text(selectedMode),
            ),
          ],
        ),
      ),
    );
  }
}
