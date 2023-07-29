import 'dart:ui';

import 'package:permission_handler/permission_handler.dart';
import 'package:logger/logger.dart';
import 'package:riverpod/riverpod.dart';
import 'package:riverpod/src/framework.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'dart:async';


var logger = Logger();

class QRLink{
  final String url;
  final String linkName;

  QRLink({required this.url, required this.linkName});
}

// QR Code URL List
final urlList = StateProvider<List<QRLink>>((ref) => [
  QRLink(url: "https://google.com", linkName: "Test")
]);


// Vigenere
final vigenereInMode = StateProvider<String>((ref) => 'Encrypt');
final vigenereOutText = StateProvider<String>((ref) => '');
final vigenereOutMode = StateProvider<String>((ref) => 'Encrypt');
