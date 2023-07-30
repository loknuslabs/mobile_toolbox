import 'package:flutter/material.dart';
import 'package:vrouter/vrouter.dart';
import 'package:vrouter/vrouter.dart';

// app colors
const burgundy = Color(0xffa5514f);
const orange = Color(0xfffdae38);
const blue = Color(0xff4fa3a5);
const background = Color(0xff264248);
const text = Color(0xFFFEFEFE);

class CustNavBar extends StatelessWidget implements PreferredSizeWidget {
  final String title; // Add a parameter to hold the title

  const CustNavBar({Key? key, required this.title}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bool showBackButton = title != 'Tool Box';

    return AppBar(
      backgroundColor: burgundy,
      title: Text(title), // Use the provided title
      leading: showBackButton // Show the back button icon if showBackButton is true
          ? IconButton(
        icon: const Icon(
          Icons.arrow_back,
          size: 35.0,
        ),
        onPressed: () {
          context.vRouter.to('/');
        },
      )
          : null,
      actions: <Widget>[
        IconButton(
          icon: const Icon(
            Icons.settings,
            size: 35.0,
          ),
          onPressed: () {
            context.vRouter.to('/settings');
            // VRouter.of(context).toNamed('Settings');
          },
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
