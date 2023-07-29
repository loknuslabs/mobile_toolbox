import 'package:client/control/provider/providers.dart';


// final selectedMode = watch(vigenereMode);

String encrypt(String message, String key) {
  String retString = ""; // init encrypted string
  int j = 0; // index key

  // goes through all the chars in the message, and encodes them to fit within the 32-126 ASCII values
  for (int charIndex = 0; charIndex < message.length; charIndex++) {
    if (j == key.length) {
      // resets the key index if the key is much shorter than the original message
      j = 0;
    }

    // converting chars to their character codes (Unicode code units)
    int plainNum = message.codeUnitAt(charIndex) - 32;
    int keyNum = key.codeUnitAt(j) - 32;

    int encryptChar = (plainNum + keyNum) % 94; // vigenere encryption formula

    retString += String.fromCharCode(encryptChar + 32);

    // increments the key index
    j++;
  }

  return retString;
}

String decrypt(String message, String key) {
  String retString = ""; // init decrypted string
  int j = 0; // index key

  // goes through all the chars in the message, and decodes them to return the original message
  for (int charIndex = 0; charIndex < message.length; charIndex++) {
    if (j == key.length) {
      // resetting the key index
      j = 0;
    }

    // converting chars to their character codes (Unicode code units)
    int plainNum = message.codeUnitAt(charIndex) - 32;
    int keyNum = key.codeUnitAt(j) - 32;

    int encryptChar = (plainNum - keyNum + 94) % 94; // vigenere decryption formula
    retString += String.fromCharCode(encryptChar + 32);

    // increments the key index
    j++;
  }

  return retString;
}
