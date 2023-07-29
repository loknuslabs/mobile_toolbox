import 'package:client/control/provider/providers.dart';
import 'package:client/view/layouts/app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vrouter/vrouter.dart';


class HomePage extends ConsumerWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    List<PageRoute> pages = [
      PageRoute(pageName: 'QR Codes', icon: Icons.qr_code),
      PageRoute(pageName: 'Streaming Data', icon: Icons.movie_creation_outlined),
      PageRoute(pageName: 'Vigenere', icon: Icons.key),
      // PageRoute(pageName: 'Server Health', icon: const Icon(Icons.health_and_safety)),
      // PageRoute(pageName: 'Car Locator', icon: const Icon(Icons.directions_car_outlined)),
      // PageRoute(pageName: 'Door Status', icon: const Icon(Icons.door_back_door_outlined)),
    ];

    return Scaffold(
      appBar: const CustNavBar(title: 'Tool Box',),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Center(
          child: GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: pages.length >= 2 ? 2 : 1,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemCount: pages.length,
            itemBuilder: (context, index) {
              final page = pages[index];
              return InkWell(
                onTap: () {
                  // Navigate to the selected page
                  VRouter.of(context).toNamed(page.pageName);
                },
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.blueGrey),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        page.icon,
                        size: 50.0,
                      ), // Replace with the desired icon for the page
                      const SizedBox(height: 8),
                      Text(page.pageName), // Display the page name
                      const SizedBox(height: 8),
                    ],
                  ),
                ),
              );
            },
          ),
        )
      )

    );
  }
}

class PageRoute{
  final String pageName;
  final IconData icon;

  PageRoute({required this.pageName, required this.icon});
}
