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
    final WorkoutType curType = ref.watch(workoutTypeProvider);
    final List<Workout> armWorkouts = ref.watch(workoutArmListProvider);
    final List<Workout> legWorkouts = ref.watch(workoutLegListProvider);
    ref.watch(workoutArmListProvider.notifier).initList();

    return Scaffold(
      appBar: const CustNavBar(title: 'Workout Tracking'),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SegmentedButton<WorkoutType>(
              style: SegmentedButton.styleFrom(
                backgroundColor: blue,
                foregroundColor: Colors.white,
                selectedForegroundColor: Colors.white,
                selectedBackgroundColor: orange,
              ),
              multiSelectionEnabled: false,
              segments: const <ButtonSegment<WorkoutType>>[
                ButtonSegment<WorkoutType>(
                    value: WorkoutType.arm,
                    label: Text('Arms')),
                ButtonSegment<WorkoutType>(
                    value: WorkoutType.leg,
                    label: Text('Legs')),
              ],
              selected: <WorkoutType>{curType},
              onSelectionChanged: (Set<WorkoutType> newSelection) {
                if (newSelection.first == WorkoutType.arm){
                  ref.watch(workoutTypeProvider.notifier).changeToArm();
                }else{
                  ref.watch(workoutTypeProvider.notifier).changeToLeg();
                }
              },
            ),

            const SizedBox(height: 10),
            const NewWorkoutWidget(),
            // Add some space between the New Workout Widget and ListView
            const SizedBox(height: 10),

            Expanded(
              // Use Expanded to ensure the ListView takes up the remaining space
              child: ReorderableListView.builder(
                itemCount: curType == WorkoutType.arm ? armWorkouts.length : legWorkouts.length,
                itemBuilder: (context, index) {
                  final curWorkout = curType == WorkoutType.arm ? armWorkouts[index] : legWorkouts[index];
                  return Slidable(
                    key: Key(curWorkout.name),
                    startActionPane: ActionPane(
                      motion: const ScrollMotion(),
                      dismissible: null,
                      children: [
                        SlidableAction(
                          onPressed: (context){
                            if (curType == WorkoutType.arm){
                              ref.watch(workoutArmListProvider.notifier).removeWorkout(curWorkout);
                            }else{
                              ref.watch(workoutLegListProvider.notifier).removeWorkout(curWorkout);
                            }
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
                              if (curType == WorkoutType.arm){
                                ref.watch(workoutArmListProvider.notifier).toggleCompleted(curWorkout);
                              }else{
                                ref.watch(workoutLegListProvider.notifier).toggleCompleted(curWorkout);
                              }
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
                  if (curType == WorkoutType.arm){
                    ref.watch(workoutArmListProvider.notifier).reorderList(oldIndex, newIndex);
                  }else{
                    ref.watch(workoutLegListProvider.notifier).reorderList(oldIndex, newIndex);
                  }
                },
              ),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
                onPressed: () {
                  if (curType == WorkoutType.arm){
                    ref.watch(workoutArmListProvider.notifier).resetAllCompleted();
                  }else{
                    ref.watch(workoutLegListProvider.notifier).resetAllCompleted();
                  }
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
