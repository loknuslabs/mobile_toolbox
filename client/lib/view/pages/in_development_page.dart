import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vrouter/vrouter.dart';

class UnknownPage extends ConsumerWidget {
  const UnknownPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Unexpected item in bagging area'),
      ),
      body: Center(
        child: InkWell(
          onTap: () {
            // Navigate to the selected page
            VRouter.of(context).toNamed('Home');
          },
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.all(100),
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.home),
                Text('Go To Home Page'),
              ],
            ),
          ),
        )
      )
    );
  }
}
