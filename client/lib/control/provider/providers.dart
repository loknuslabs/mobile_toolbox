import 'dart:ui';

import 'package:permission_handler/permission_handler.dart';
import 'package:logger/logger.dart';
import 'package:riverpod/riverpod.dart';
import 'package:riverpod/src/framework.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'dart:async';
import 'package:shared_preferences/shared_preferences.dart';

final prefs = SharedPreferences.getInstance();

var logger = Logger();

class QRLink{
  final String url;
  final String linkName;

  QRLink({required this.url, required this.linkName});
}

// QR Code URL List
final urlList = StateProvider<List<String>>((ref) => [
  'http://google.com'
]);

final urlListInit = FutureProvider((ref) async {
  final prefs = await SharedPreferences.getInstance();
  List<String> newUrlList = prefs.getStringList('urlList') ?? [];

  ref.read(urlList.notifier).state = newUrlList;
});

final saveURLProvider = FutureProvider.family<bool, String>((ref, url) async {

  final prefs = await SharedPreferences.getInstance();
  List<String> temp = ref.watch(urlList);
  temp.add(url);
  ref.read(urlList.notifier).state = temp;

  prefs.setStringList('urlList', temp);

  return true;
});

final removeURLProvider = FutureProvider.family<bool, String>((ref, url) async {

  final prefs = await SharedPreferences.getInstance();
  List<String> temp = ref.watch(urlList);
  temp.removeAt(temp.indexOf(url));
  ref.read(urlList.notifier).state = temp;

  prefs.setStringList('urlList', temp);

  return true;
});


// Vigenere
final vigenereInMode = StateProvider<String>((ref) => 'Encrypt');
final vigenereOutText = StateProvider<String>((ref) => '');
final vigenereOutMode = StateProvider<String>((ref) => 'Encrypt');
