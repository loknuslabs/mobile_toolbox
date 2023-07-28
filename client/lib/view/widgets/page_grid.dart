import 'package:client/control/provider/providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vrouter/vrouter.dart';

class PageSelectorGrid extends ConsumerWidget {
  final List<String> pageNames;

  const PageSelectorGrid({
    Key? key,
    required this.pageNames,
  }) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: pageNames.length >= 2 ? 2 : 1,
        crossAxisSpacing: 4,
        mainAxisSpacing: 8,
      ),
      itemCount: pageNames.length,
      itemBuilder: (context, index) {
        final pageName = pageNames[index];
        return InkWell(
          onTap: () {
            // Navigate to the selected page
            VRouter.of(context).toNamed(pageName);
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
                const Icon(Icons.pages), // Replace with the desired icon for the page
                const SizedBox(height: 8),
                Text(pageName), // Display the page name
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: () {
                    // Handle additional logic for the page if needed
                  },
                  child: const Text('Go to Page'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}