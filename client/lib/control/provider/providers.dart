import 'dart:ui';

import 'package:client/control/services/streaming_availability.dart';
import 'package:client/model/stream_response_model.dart';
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

// ------------------------- QR Code URL List -------------------------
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


// ------------------------- QR Code URL List -------------------------
final vigenereInMode = StateProvider<String>((ref) => 'Encrypt');
final vigenereOutText = StateProvider<String>((ref) => '');
final vigenereOutMode = StateProvider<String>((ref) => 'Encrypt');


// ------------------------- Movie/TV streaming -------------------------
final queryAppKey = StateProvider<String>((ref) => '');
final queryCountry = StateProvider<String>((ref) => 'us');
final queryResponse = StateProvider<List<StreamResponseModel>>((ref) => []);

final streamingInitProvider = FutureProvider((ref) async {
  final prefs = await SharedPreferences.getInstance();

  ref.read(queryAppKey.notifier).state = prefs.getString('streamingAppKey') ?? 'Not Assigned';
  ref.read(queryCountry.notifier).state = prefs.getString('streamingCountry') ?? 'us';

});

final saveQueryAppKey = FutureProvider.family<bool, String>((ref, appKey) async {

  final prefs = await SharedPreferences.getInstance();

  ref.read(queryAppKey.notifier).state = appKey;
  prefs.setString('streamingAppKey', appKey);

  return true;
});

final streamingProvider = FutureProvider.family<List<StreamResponseModel>, String>
  ((ref, title) async {

  String country = ref.watch(queryCountry);
  String userAppKey = ref.watch(queryAppKey);
  StreamApiService service = StreamApiService();
  List<StreamResponseModel> streamingList = await service.getStreamingInfo(title, country, userAppKey);

  ref.read(queryResponse.notifier).state = streamingList;
  return streamingList;
});
