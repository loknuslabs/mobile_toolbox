import 'package:client/control/provider/providers.dart';
import 'package:client/view/layouts/app_bar.dart';
import 'package:client/view/widgets/page_grid.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class HomePage extends ConsumerWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    const List<String> pageNames = ['QR Codes', 'Server Health', 'Vigenere',
    'Car Locator', 'Daily Progress', 'Door Status', 'Settings'];

    return const Scaffold(
      appBar: CustNavBar(),
      body: Center(
        child: PageSelectorGrid(pageNames: pageNames),
      )
    );
  }
}
