import 'package:client/control/provider/providers.dart';
import 'package:client/view/layouts/app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_flutter/qr_flutter.dart';

final urlTextController = TextEditingController();

const blue = Color(0xff4fa3a5);
const orange = Color(0xfffdae38);
const background = Color(0xff264248);

class QRCodePage extends ConsumerWidget {
  const QRCodePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final linkList = ref.watch(urlList);
    ref.watch(urlListInit);

    return Scaffold(
      appBar: const CustNavBar(title: 'QR Codes'),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: urlTextController,
                    decoration: const InputDecoration(
                      labelStyle: TextStyle(color: blue),
                      labelText: 'Add URL',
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
                  onPressed: () {
                    if (urlTextController.text.isNotEmpty){
                      ref.watch(saveURLProvider(urlTextController.text));
                      urlTextController.text = "";
                    }
                  },
                  icon: const Icon(Icons.add),
                ),
              ],
            ),
            const SizedBox(height: 10), // Add some space between the Row and ListView
            Expanded(
              // Use Expanded to ensure the ListView takes up the remaining space
              child: ListView.builder(
                itemCount: linkList.length,
                itemBuilder: (context, index) {
                  final url = linkList[index];
                  return ListTile(
                    title: Text(url),
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return Dialog(
                            backgroundColor: orange,
                            child: Container(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const SizedBox(height: 16),
                                  QrImageView(
                                    data: url,
                                    version: QrVersions.auto,
                                    size: 200.0,
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                      url,
                                    style: const TextStyle(
                                      fontStyle: FontStyle.italic,
                                      color: background,
                                      fontSize: 18
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: () {
                                      ref.watch(removeURLProvider(url));
                                      Navigator.pop(context);
                                    },
                                    icon: const Icon(
                                      Icons.delete,
                                      color: background,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

