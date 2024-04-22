import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../control/provider/providers.dart';

const blue = Color(0xff4fa3a5);
const orange = Color(0xfffdae38);

class WorkoutEditModal extends ConsumerWidget {
  final Workout workout;

  const WorkoutEditModal({
    super.key,
    required this.workout
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final WorkoutType curType = ref.watch(workoutTypeProvider);

    return SingleChildScrollView(
      child: Container(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              workout.name,
              style: const TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20.0),
            TextFormField(
              initialValue: workout.weight.toString(),
              keyboardType: TextInputType.number,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Weight (lbs)',
                labelStyle: TextStyle(color: blue),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: blue),
                ),
              ),
              onChanged: (value) {
                // Update weight value
                if (value.isNotEmpty){
                  workout.weight = int.parse(value);
                }
              },
            ),
            const SizedBox(height: 15.0),
            TextFormField(
              initialValue: workout.reps.toString(),
              keyboardType: TextInputType.number,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Reps',
                labelStyle: TextStyle(color: blue),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: blue),
                ),
              ),
              onChanged: (value) {
                // Update reps value
                if (value.isNotEmpty){
                  workout.reps = int.parse(value);
                }
              },
            ),
            const SizedBox(height: 15.0),
            TextFormField(
              initialValue: workout.sets.toString(),
              keyboardType: TextInputType.number,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Sets',
                labelStyle: TextStyle(color: blue),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: blue),
                ),
              ),
              onChanged: (value) {
                // Update sets value
                if (value.isNotEmpty){
                  workout.sets = int.parse(value);
                }
              },
            ),
            const SizedBox(height: 15.0),
            ElevatedButton(
              onPressed: () {
                if (curType == WorkoutType.arm){
                  ref.watch(workoutArmListProvider.notifier).editWorkout(workout);
                }else{
                  ref.watch(workoutLegListProvider.notifier).editWorkout(workout);
                }
                // Close modal bottom sheet
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: orange
              ),
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }
}
