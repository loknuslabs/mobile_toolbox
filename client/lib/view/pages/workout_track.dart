import 'package:client/control/provider/providers.dart';
import 'package:client/view/layouts/app_bar.dart';
import 'package:client/view/widgets/edit_workout_widget.dart';
import 'package:client/view/widgets/new_workout_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

final newWorkoutTextController = TextEditingController();
final newWeightTextController = TextEditingController();
final newRepTextController = TextEditingController();
final newSetTextController = TextEditingController();

const blue = Color(0xff4fa3a5);
const orange = Color(0xfffdae38);
const background = Color(0xff264248);
const burgundy = Color(0xffa5514f);

class WorkoutTracker extends ConsumerWidget {
  const WorkoutTracker({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<Workout> workouts = ref.watch(workoutListProvider);
    ref.watch(workoutListProvider.notifier).initList();

    return Scaffold(
      appBar: const CustNavBar(title: 'Workout Tracking'),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const NewWorkoutWidget(),
            // Add some space between the New Workout Widget and ListView
            const SizedBox(height: 10),

            Expanded(
              // Use Expanded to ensure the ListView takes up the remaining space
              child: ReorderableListView.builder(
                itemCount: workouts.length,
                itemBuilder: (context, index) {
                  final curWorkout = workouts[index];
                  return Slidable(
                    key: Key(curWorkout.name),
                    startActionPane: ActionPane(
                      motion: const ScrollMotion(),
                      dismissible: null,
                      children: [
                        SlidableAction(
                          onPressed: (context){
                            ref.watch(workoutListProvider.notifier).removeWorkout(curWorkout);
                          },
                          backgroundColor: burgundy,
                          foregroundColor: Colors.white,
                          icon: Icons.delete,
                        ),
                        SlidableAction(
                          onPressed: (context){
                            showDialog(
                                context: context,
                                builder: (BuildContext context){
                                  return AlertDialog(
                                    content: SingleChildScrollView(
                                      child: WorkoutEditModal(key: key, workout: curWorkout),
                                    ),
                                  );
                                }
                            );
                          },
                          backgroundColor: blue,
                          foregroundColor: Colors.white,
                          icon: Icons.edit,
                        ),
                      ],
                    ),

                      child: ListTile(
                          title: Text(curWorkout.name),
                          subtitle: Text('Weight: ${curWorkout.weight} lbs | Reps: ${curWorkout.reps} | Sets: ${curWorkout.sets}'),
                          trailing: IconButton(
                            onPressed: () {
                              ref.watch(workoutListProvider.notifier).toggleCompleted(curWorkout);
                            },
                            icon: curWorkout.completed ? const Icon(Icons.check_box) : const Icon(Icons.check_box_outline_blank),
                          )
                      ),
                  );
                },
                onReorder: (oldIndex, newIndex) {
                  if (oldIndex < newIndex){
                    newIndex -= 1;
                  }
                  ref.watch(workoutListProvider.notifier).reorderList(oldIndex, newIndex);
                },
              ),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
                onPressed: () {
                  ref.watch(workoutListProvider.notifier).resetAllCompleted();
                },
                style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: blue
                ),
                child: const Text("Reset All"),
            ),
          ],
        ),
      ),
    );
  }
}
