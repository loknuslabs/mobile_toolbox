import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../control/provider/providers.dart';
import '../../control/services/vigenere.dart';
import '../layouts/app_bar.dart';

const burgundy = Color(0xffa5514f);
const orange = Color(0xfffdae38);
const blue = Color(0xff4fa3a5);
const darkBlue = Color(0xff264248);

final keyController = TextEditingController();
final plainTextController = TextEditingController();

class VigenerePage extends ConsumerWidget {
  const VigenerePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedInMode = ref.watch(vigenereInMode);
    final encryptedText = ref.watch(vigenereOutText);
    final selectedOutMode = ref.watch(vigenereOutMode);

    return Scaffold(
      appBar: const CustNavBar(title: 'Vigenere',),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: keyController,
                    decoration: const InputDecoration(
                      labelStyle: TextStyle(
                        color: blue
                      ),
                      labelText: 'KEY',
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: blue),
                      ),
                    ),
                    minLines: 1,
                    maxLines: 2, // Allow multiple lines
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                Text(
                  selectedInMode.toUpperCase(),
                  style: const TextStyle(
                    fontSize: 16,
                  ),
                ),
                const SizedBox(
                  width: 5,
                ),
                Switch(
                  activeTrackColor: darkBlue,
                  inactiveTrackColor: blue,
                  value: selectedInMode == 'Decrypt',
                  onChanged: (newValue) {
                    ref.read(vigenereInMode.notifier).state =
                    newValue ? 'Decrypt' : 'Encrypt';
                  },
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: plainTextController,
                    decoration: InputDecoration(
                      labelStyle: const TextStyle(
                          color: blue
                      ),
                      labelText: 'TEXT TO ${selectedInMode.toUpperCase()}',
                      focusedBorder: const OutlineInputBorder(
                        borderSide: BorderSide(color: blue),
                      ),
                    ),
                    minLines: 1,
                    maxLines: 10, // Allow multiple lines
                    keyboardType: TextInputType.multiline, // Enable the Enter key for new lines
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                IconButton(
                  onPressed: () async {
                    ClipboardData? data = await Clipboard.getData(Clipboard.kTextPlain);
                    if (data != null) {
                      plainTextController.text = data.text!;
                    }
                  },
                  icon: const Icon(Icons.paste),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        ref.read(vigenereOutMode.notifier).state = selectedInMode;
                        if (selectedInMode == 'Encrypt'){
                          ref.read(vigenereOutText.notifier).state =
                              encrypt(plainTextController.text, keyController.text);
                        }else{
                          ref.read(vigenereOutText.notifier).state =
                              decrypt(plainTextController.text, keyController.text);
                        }
                      },
                      style: ElevatedButton.styleFrom(
                          foregroundColor: Colors.white,
                          backgroundColor: orange
                      ),
                      child: Text(selectedInMode),
                    ),
                ),
                const SizedBox(width: 20),
                ElevatedButton(
                  onPressed: () {
                    keyController.text = "";
                    plainTextController.text = "";
                    ref.read(vigenereOutText.notifier).state =
                        encrypt(plainTextController.text, keyController.text);
                  },
                  style: ElevatedButton.styleFrom(
                      foregroundColor: Colors.white,
                      backgroundColor: burgundy
                  ),
                  child: const Text("Clear"),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "${selectedOutMode}ed text:",
                  style: const TextStyle(
                    fontSize: 18,
                  ),
                ),
                IconButton(
                  onPressed: () {
                    // Implement the copy functionality here
                    Clipboard.setData(ClipboardData(text: encryptedText));
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('${selectedOutMode}ed text copied to clipboard')),
                    );
                  },
                  icon: const Icon(Icons.copy),
                ),
              ],
            ),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: blue, // Set the color of the border
                    width: 1.0, // Set the width of the border
                  ),
                  borderRadius: BorderRadius.circular(8.0), // Set the border radius if you want rounded corners
                ),
                child: SelectableText(
                  encryptedText,
                  style: const TextStyle(
                    fontSize: 16,
                  ),
                  maxLines: 10, // Allow multiple lines and limit to 10 lines
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
