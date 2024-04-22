import 'dart:convert';

import 'package:client/control/services/streaming_availability.dart';
import 'package:client/model/stream_response_model.dart';
import 'package:logger/logger.dart';
import 'package:riverpod/riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

final prefs = SharedPreferences.getInstance();

var logger = Logger();

class QRLink{
  final String url;
  final String linkName;

  QRLink({required this.url, required this.linkName});
}

// Workout structure
class Workout {
  String name;
  int weight;
  int reps;
  int sets;
  bool completed;

  Workout({
    required this.name,
    required this.weight,
    required this.reps,
    required this.sets,
    this.completed = false,
  });

  Map<String, dynamic> toJson(){
    return{
      'name': name,
      'weight': weight,
      'reps': reps,
      'sets': sets,
      'completed': completed,
    };
  }

  factory Workout.fromJson(Map<String, dynamic> json) {
    return Workout(
      name: json['name'],
      weight: json['weight'],
      reps: json['reps'],
      sets: json['sets'],
      completed: json['completed'],
    );
  }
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


// ------------------------- Workout Tracking -------------------------
final workoutList = StateProvider<List<Workout>>((ref) => []);

final workoutListInit = FutureProvider((ref) async {
  final prefs = await SharedPreferences.getInstance();
  String? origJson = prefs.getString("workoutList");

  if (origJson != null && origJson.isNotEmpty){
    List<Workout> temp = (jsonDecode(origJson) as List).map((i) => Workout.fromJson(i)).toList();
    ref.read(workoutList.notifier).state = temp;
    return true;
  }else{
    return false;
  }
});

final saveWorkout = FutureProvider.family<bool, Workout>((ref, workout) async{
  final prefs = await SharedPreferences.getInstance();
  List<Workout> temp = ref.watch(workoutList);
  temp.add(workout);
  ref.read(workoutList.notifier).state = temp;

  var saved = await prefs.setString('workoutList', jsonEncode(temp));
  return saved;
});

final deleteWorkout = FutureProvider.family<bool, Workout>((ref, workout) async{
  final prefs = await SharedPreferences.getInstance();
  List<Workout> temp = ref.watch(workoutList);
  temp.remove(workout);
  ref.read(workoutList.notifier).state = temp;

  var saved = await prefs.setString('workoutList', jsonEncode(temp));
  return saved;
});

final editWorkout = FutureProvider.family<bool, Workout>((ref, workout) async{
  final prefs = await SharedPreferences.getInstance();
  List<Workout> temp = ref.watch(workoutList);
  var index = temp.indexOf(workout);
  temp.remove(workout);
  temp.insert(index, workout);
  ref.read(workoutList.notifier).state = temp;

  var saved = await prefs.setString('workoutList', jsonEncode(temp));
  return saved;
});



