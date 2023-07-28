import 'package:client/control/provider/providers.dart';
import 'package:client/view/widgets/page_grid.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class HomePage extends ConsumerWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    const List<String> pageNames = ['qr_codes', 'server_commands', 'vigenere',
    'car_locator', 'daily_progress', 'door_status', 'settings'];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tool Box'),
      ),
      body: const Center(
        child: PageSelectorGrid(pageNames: pageNames),
      )
    );
  }
}
