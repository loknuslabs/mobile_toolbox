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

class NewWorkoutWidget extends ConsumerWidget {
  const NewWorkoutWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: newWorkoutTextController,
            textInputAction: TextInputAction.next,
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
        Expanded(
          child: TextField(
            controller: newWeightTextController,
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.next,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: const InputDecoration(
              labelStyle: TextStyle(color: blue),
              labelText: 'Weight (lbs)',
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: blue),
              ),
            ),
          ),
        ),
        const SizedBox(
          width: 10,
        ),
        Expanded(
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
        Expanded(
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
          ),
        ),
        IconButton(
          onPressed: () {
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
                  sets: sets ?? 0);
              ref.watch(workoutListProvider.notifier).addWorkout(newWorkout);

              newWorkoutTextController.text = "";
              newWeightTextController.text = "";
              newRepTextController.text = "";
              newSetTextController.text = "";
            }
          },
          icon: const Icon(Icons.add),
        ),
      ],
    );
  }
}
