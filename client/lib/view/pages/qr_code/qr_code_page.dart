import 'package:client/view/layouts/app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


class QRCodePage extends ConsumerWidget {
  const QRCodePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    return const Scaffold(
        appBar: CustNavBar(title: 'QR Codes',),
        body: Center(

        )
    );
  }
}