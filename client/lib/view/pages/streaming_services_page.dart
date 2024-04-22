import 'package:client/control/provider/providers.dart';
import 'package:client/view/layouts/app_bar.dart';
import 'package:client/view/widgets/movie_series_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final titleTextController = TextEditingController();

const blue = Color(0xff4fa3a5);
const orange = Color(0xfffdae38);
const background = Color(0xff264248);
const text = Color(0xFFFEFEFE);

class StreamingServicesPage extends ConsumerWidget {
  const StreamingServicesPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final streamingList = ref.watch(queryResponse);
    ref.watch(streamingInitProvider);

    return Scaffold(
      appBar: const CustNavBar(title: 'Streaming Availability'),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: titleTextController,
                    decoration: const InputDecoration(
                      labelStyle: TextStyle(color: blue),
                      labelText: 'Enter Movie/Series Title',
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: blue),
                      ),
                    ),
                    onSubmitted: (value) {
                      if (titleTextController.text.isNotEmpty){
                        FocusScope.of(context).unfocus();
                        ref.watch(streamingProvider(titleTextController.text));
                      }
                    },
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                IconButton(
                  onPressed: () {
                    if (titleTextController.text.isNotEmpty){
                      FocusScope.of(context).unfocus();
                      ref.watch(streamingProvider(titleTextController.text));
                    }
                  },
                  icon: const Icon(Icons.search_rounded),
                ),
              ],
            ),
            const SizedBox(height: 10), // Add some space between the Row and ListView
            Expanded(
              child: ListView.builder(
                itemCount: streamingList.length,
                itemBuilder: (context, index) {
                  final entity = streamingList[index];
                  return Card(
                    elevation: 4,
                    margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                    child: InkWell( // Wrap the Card in an InkWell to make it tappable
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (context) {
                            return MovieSeriesInfoWidget(streamModel: entity);
                          },
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          image: DecorationImage(
                            image: NetworkImage(entity.backdropURL!='' ? entity.backdropURL :
                            'https://st3.depositphotos.com/1064045/15061/i/600/depositphotos_150614902-stock-photo-unusual-cinema-concept-3d-illustration.jpg'),
                            fit: BoxFit.cover,
                          ),
                        ),
                        child: ListTile(
                          title: FractionallySizedBox( // Wrap the Text with FractionallySizedBox
                            widthFactor: 0.9, // Set the widthFactor to 0.9 (90% of the available width)
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.4),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                "${entity.title} (${entity.year})",
                                style: const TextStyle(
                                  color: text,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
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
