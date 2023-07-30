import 'package:client/control/provider/providers.dart';
import 'package:client/view/layouts/app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final streamingAppKeyTextController = TextEditingController();

const blue = Color(0xff4fa3a5);
const orange = Color(0xfffdae38);
const background = Color(0xff264248);

class SettingsPage extends ConsumerWidget {
  const SettingsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final String appKey = ref.watch(queryAppKey);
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
          ],
        ),
      ),
    );
  }
}
