import 'dart:convert';

import 'package:client/control/services/streaming_availability.dart';
import 'package:client/model/stream_response_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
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

enum WorkoutType { leg, arm }

// Workout structure
class Workout {
  String name;
  int weight;
  int reps;
  int sets;
  bool completed;
  WorkoutType type;

  Workout({
    required this.name,
    required this.weight,
    required this.reps,
    required this.sets,
    required this.type,
    this.completed = false,
  });

  Map<String, dynamic> toJson(){
    return{
      'name': name,
      'weight': weight,
      'reps': reps,
      'sets': sets,
      'type': type.name,
      'completed': completed,
    };
  }

  factory Workout.fromJson(Map<String, dynamic> json) {
    WorkoutType type = WorkoutType.arm;
    if (json['type'] == "leg"){
      type = WorkoutType.leg;
    }
    return Workout(
      name: json['name'],
      weight: json['weight'],
      reps: json['reps'],
      sets: json['sets'],
      type: type,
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
final workoutArmListProvider = StateNotifierProvider<WorkoutListNotifier, List<Workout>>((ref) {
  return WorkoutListNotifier(state: [], localLocationName: "armWorkoutList");
});
final workoutLegListProvider = StateNotifierProvider<WorkoutListNotifier, List<Workout>>((ref) {
  return WorkoutListNotifier(state: [], localLocationName: 'legWorkoutList');
});
final workoutTypeProvider = StateNotifierProvider<WorkoutTypeNotifier, WorkoutType>((ref) {
  return WorkoutTypeNotifier(WorkoutType.arm);
});

class WorkoutListNotifier extends StateNotifier<List<Workout>>{
  final String localLocationName;
  WorkoutListNotifier({required List<Workout> state, required this.localLocationName}) : super(state);

  Future<void> initList() async{
    final prefs = await SharedPreferences.getInstance();
    String? origJson = prefs.getString(localLocationName);

    if (origJson != null && origJson.isNotEmpty){
      List<Workout> temp = (jsonDecode(origJson) as List).map((i) => Workout.fromJson(i)).toList();
      state = temp;
    }
  }

  Future<void> importData(String jsonData) async{
    List<Workout> temp = (jsonDecode(jsonData) as List).map((i) => Workout.fromJson(i)).toList();
    state = temp;

    final prefs = await SharedPreferences.getInstance();
    prefs.setString(localLocationName, jsonEncode(state));
  }

  Future<String> exportData() async{
    return jsonEncode(state).toString();
  }

  Future<void> addWorkout(Workout workout) async{
    for (int i = 0; i < state.length; i++){
      var temp = state[i].name;
      if (temp == workout.name){
        return;
      }
    }
    logger.i(jsonEncode(workout).toString());
    state.add(workout);

    final prefs = await SharedPreferences.getInstance();
    prefs.setString(localLocationName, jsonEncode(state));
  }

  Future<void> removeWorkout(Workout workout) async{
    for (int i = 0; i < state.length; i++){
      var temp = state[i].name;
      if (temp == workout.name){
        state.removeAt(i);
      }
    }

    final prefs = await SharedPreferences.getInstance();
    prefs.setString(localLocationName, jsonEncode(state));
  }

  Future<void> editWorkout(Workout workout) async{
    for (int i = 0; i < state.length; i++){
      var temp = state[i];
      if (temp.name == workout.name){
        state.removeAt(i);
        state.insert(i, workout);
      }
    }
    
    final prefs = await SharedPreferences.getInstance();
    prefs.setString(localLocationName, jsonEncode(state));
  }

  Future<void> toggleCompleted(Workout workout) async{
    for (int i = 0; i < state.length; i++){
      var temp = state[i];
      if (temp.name == workout.name){
        temp.completed = !temp.completed;
      }
    }

    final prefs = await SharedPreferences.getInstance();
    prefs.setString(localLocationName, jsonEncode(state));
  }

  Future<void> reorderList(int oldIndex, int newIndex) async{
    if (oldIndex >= 0 && oldIndex < state.length && newIndex >= 0 && newIndex < state.length) {
      if (oldIndex != newIndex) {
        final Workout item = state.removeAt(oldIndex);
        state.insert(newIndex, item);
      }
    }

    final prefs = await SharedPreferences.getInstance();
    prefs.setString(localLocationName, jsonEncode(state));
  }

  Future<void> resetAllCompleted() async{
    for (int i = 0; i < state.length; i++){
      state[i].completed = false;
    }

    final prefs = await SharedPreferences.getInstance();
    prefs.setString(localLocationName, jsonEncode(state));
  }
}

class WorkoutTypeNotifier extends StateNotifier<WorkoutType>{
  WorkoutTypeNotifier(WorkoutType state) : super(state);

  Future<void> changeToArm() async{
    state = WorkoutType.arm;
  }

  Future<void> changeToLeg() async{
    state = WorkoutType.leg;
  }
}

