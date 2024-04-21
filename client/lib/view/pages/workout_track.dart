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

class WorkoutTracker extends ConsumerWidget {
  const WorkoutTracker({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final workouts = ref.watch(workoutList);
    ref.watch(workoutListInit);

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
              child: ListView.builder(
                itemCount: workouts.length,
                itemBuilder: (context, index) {
                  final curWorkout = workouts[index];
                  return Slidable(
                    startActionPane: ActionPane(
                      motion: const ScrollMotion(),
                      dismissible: DismissiblePane(
                        onDismissed: () {},
                      ),
                      children: [
                        SlidableAction(
                          onPressed: (context){
                            // todo delete
                          },
                          backgroundColor: blue,
                          foregroundColor: Colors.white,
                          icon: Icons.delete,
                        ),
                        SlidableAction(
                          onPressed: (context){
                            WorkoutEditModal(key: key, workout: curWorkout);
                          },
                          backgroundColor: blue,
                          foregroundColor: Colors.white,
                          icon: Icons.edit,
                        ),
                      ],
                    ),

                      child: ListTile(
                          leading: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                  onPressed: () {
                                    if (index > 0){
                                      // todo workout with one above
                                    }
                                  },
                                  icon: const Icon(Icons.arrow_upward)
                              ),
                              IconButton(
                                  onPressed: () {
                                    if (index < workouts.length - 1){
                                      // todo workout with one below
                                    }
                                  },
                                  icon: const Icon(Icons.arrow_downward)
                              ),
                            ],
                          ),
                          title: Text(curWorkout.name),
                          subtitle: Text('Weight: ${curWorkout.weight} lbs | Reps: ${curWorkout.reps} | Sets: ${curWorkout.sets}'),
                          trailing: IconButton(
                            onPressed: () {
                              if (curWorkout.completed){
                                // todo Set to uncompleted
                              }else {
                                // todo set to completed
                              }
                            },
                            icon: curWorkout.completed ? const Icon(Icons.check_box) : const Icon(Icons.check_box_outline_blank),
                          )
                      ),
                  );
                },
              ),

              // todo add (uncheck all) button
              // todo add export/import button

            ),
          ],
        ),
      ),
    );
  }
}
