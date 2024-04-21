import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../control/provider/providers.dart';

class WorkoutEditModal extends ConsumerWidget {
  final Workout workout;

  const WorkoutEditModal({
    Key? key,
    required this.workout
  }) : super(key:key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final workouts = ref.watch(workoutList);
    ref.watch(workoutList);

    return SingleChildScrollView(
      child: Container(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Edit Workout',
              style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20.0),
            TextFormField(
              initialValue: workout.weight.toString(),
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Weight (lbs)'),
              onChanged: (value) {
                // Update weight value
                workout.weight = int.parse(value);
              },
            ),
            TextFormField(
              initialValue: workout.reps.toString(),
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Reps'),
              onChanged: (value) {
                // Update reps value
                workout.reps = int.parse(value);
              },
            ),
            TextFormField(
              initialValue: workout.sets.toString(),
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Sets'),
              onChanged: (value) {
                // Update sets value
                workout.sets = int.parse(value);
              },
            ),
            const SizedBox(height: 20.0),
            ElevatedButton(
              onPressed: () {
                // todo update store

                // Close modal bottom sheet
                Navigator.pop(context);
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }
}
