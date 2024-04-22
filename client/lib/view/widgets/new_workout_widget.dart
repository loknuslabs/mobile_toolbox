import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../control/provider/providers.dart';

final newWorkoutTextController = TextEditingController();
final newWeightTextController = TextEditingController();
final newRepTextController = TextEditingController();
final newSetTextController = TextEditingController();

const blue = Color(0xff4fa3a5);
const orange = Color(0xfffdae38);
const background = Color(0xff264248);

void submitNewWorkout(WidgetRef ref, WorkoutType curType) async {
  if (newWorkoutTextController.text.isNotEmpty &&
      newWeightTextController.text.isNotEmpty &&
      newRepTextController.text.isNotEmpty &&
      newSetTextController.text.isNotEmpty ){

    int? weight = int.tryParse(newWeightTextController.text);
    int? reps = int.tryParse(newRepTextController.text);
    int? sets = int.tryParse(newSetTextController.text);

    var newWorkout = Workout(name: newWorkoutTextController.text,
        weight: weight ?? 0,
        reps: reps ?? 0,
        sets: sets ?? 0,
        type: curType);

    if (curType == WorkoutType.arm){
      ref.watch(workoutArmListProvider.notifier).addWorkout(newWorkout);
    }else{
      ref.watch(workoutLegListProvider.notifier).addWorkout(newWorkout);
    }

    newWorkoutTextController.text = "";
    newWeightTextController.text = "";
    newRepTextController.text = "";
    newSetTextController.text = "";
  }
}

class NewWorkoutWidget extends ConsumerWidget {
  const NewWorkoutWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final WorkoutType curType = ref.watch(workoutTypeProvider);

    return Row(
      children: [
        Expanded(
          flex: 3,
          child: TextField(
            controller: newWorkoutTextController,
            textInputAction: TextInputAction.next,
            textCapitalization: TextCapitalization.words,
            decoration: const InputDecoration(
              labelStyle: TextStyle(color: blue),
              labelText: 'Workout',
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: blue),
              ),
            ),
          ),
        ),
        const SizedBox(
          width: 10,
        ),
        Flexible(
          child: TextField(
            controller: newWeightTextController,
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.next,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: const InputDecoration(
              labelStyle: TextStyle(color: blue),
              labelText: 'lbs',
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: blue),
              ),
            ),
          ),
        ),
        const SizedBox(
          width: 10,
        ),
        Flexible(
          child: TextField(
            controller: newRepTextController,
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.next,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: const InputDecoration(
              labelStyle: TextStyle(color: blue),
              labelText: 'Reps',
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: blue),
              ),
            ),
          ),
        ),
        const SizedBox(
          width: 10,
        ),
        Flexible(
          child: TextField(
            controller: newSetTextController,
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.done,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: const InputDecoration(
              labelStyle: TextStyle(color: blue),
              labelText: 'Sets',
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: blue),
              ),
            ),
            onSubmitted: (value) {
              submitNewWorkout(ref, curType);
            },
          ),
        ),
        IconButton(
          onPressed: () {
            submitNewWorkout(ref, curType);
          },
          icon: const Icon(Icons.add),
        ),
      ],
    );
  }
}
