import 'package:client/control/provider/providers.dart';
import 'package:client/view/layouts/app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final streamingAppKeyTextController = TextEditingController();
final workoutTextController = TextEditingController();

const blue = Color(0xff4fa3a5);
const orange = Color(0xfffdae38);
const background = Color(0xff264248);

class SettingsPage extends ConsumerWidget {
  const SettingsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final String appKey = ref.watch(queryAppKey);
    final List<Workout> armWorkouts = ref.watch(workoutArmListProvider);
    final List<Workout> legWorkouts = ref.watch(workoutLegListProvider);
    final WorkoutType curType = ref.watch(workoutTypeProvider);
    ref.watch(streamingInitProvider);

    return Scaffold(
      appBar: const CustNavBar(title: 'Settings'),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: streamingAppKeyTextController,
                    decoration: const InputDecoration(
                      labelStyle: TextStyle(color: blue),
                      labelText: 'Update Streaming Data App Key',
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: blue),
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                IconButton(
                  onPressed: () async {
                    ClipboardData? data = await Clipboard.getData(Clipboard.kTextPlain);
                    if (data != null) {
                      streamingAppKeyTextController.text = data.text!;
                    }
                  },
                  icon: const Icon(Icons.paste),
                ),
                IconButton(
                  onPressed: () async {
                    if (streamingAppKeyTextController.text.isNotEmpty){
                      ref.watch(saveQueryAppKey(streamingAppKeyTextController.text));
                    }else{
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Current appKey: [$appKey]'))
                      );
                    }
                  },
                  icon: const Icon(Icons.save_as_rounded),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                    child: TextField(
                      controller: workoutTextController,
                      minLines: 3,
                      maxLines: 15,
                      decoration: const InputDecoration(
                        labelStyle: TextStyle(color: blue),
                        labelText: 'Import Workout Tracking Data',
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: blue),
                        ),
                      ),
                    ),
                ),

                const SizedBox(
                  width: 10,
                ),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Row(
                      children: [
                        IconButton(
                          onPressed: () {
                            workoutTextController.text = "";
                          },
                          icon: const Icon(Icons.clear),
                        ),
                        IconButton(
                          onPressed: () async {
                            ClipboardData? data = await Clipboard.getData(Clipboard.kTextPlain);
                            if (data != null) {
                              workoutTextController.text = data.text!;
                            }
                          },
                          icon: const Icon(Icons.paste),
                        ),
                        IconButton(
                          onPressed: () async {
                            if (workoutTextController.text.isNotEmpty){
                              if (curType == WorkoutType.arm){
                                ref.watch(workoutArmListProvider.notifier).importData(workoutTextController.text);
                              }else{
                                ref.watch(workoutLegListProvider.notifier).importData(workoutTextController.text);
                              }
                              workoutTextController.text = "";
                              ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Data Saved'))
                              );
                            }else{
                              int workoutLength = curType == WorkoutType.arm ? armWorkouts.length : legWorkouts.length;
                              ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Workout Count: [$workoutLength]'))
                              );
                            }
                          },
                          icon: const Icon(Icons.save),
                        ),
                        IconButton(
                          onPressed: () async {
                            String data = "";
                            if (curType == WorkoutType.arm){
                              data = await ref.watch(workoutArmListProvider.notifier).exportData();
                            }else{
                              data = await ref.watch(workoutLegListProvider.notifier).exportData();
                            }
                            Clipboard.setData(ClipboardData(text: data));

                            ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Data Copied to Clipboard'))
                            );
                          },
                          icon: const Icon(Icons.send_and_archive),
                        ),
                      ],
                    ),

                    const SizedBox(width: 10),

                    Row(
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
                      ],
                    ),
                  ],
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
