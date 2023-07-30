import 'dart:io';
import 'package:client/model/stream_response_model.dart';
import 'package:client/view/layouts/app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

const text = Color(0xFFFEFEFE);

String capitalizeFirst(String input) {
  if (input.isEmpty) return input;
  return input[0].toUpperCase() + input.substring(1);
}

String handleType(String type, String quality){
  if (type == 'addon') {type='Add-On';}
  if (quality == ''){
    return capitalizeFirst(type);
  }
  return '${capitalizeFirst(type)} (${quality.toUpperCase()})';
}

void launchURL(String url) async {
  Uri link = Uri.parse(url);

  if (await canLaunchUrl(link) && !Platform.isAndroid) {
    await launchUrl(link);
  } else {
    logger.i('Could not launch $url');
  }
}

class MovieSeriesInfoWidget extends ConsumerWidget {
  final StreamResponseModel streamModel;
  
  const MovieSeriesInfoWidget({
    Key? key,
    required this.streamModel
  }) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Container(
              color: background,
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16), // Adjust the radius value as needed
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Image.network(streamModel.backdropURL != ''
                            ? streamModel.backdropURL
                            : 'https://st3.depositphotos.com/1064045/15061/i/600/depositphotos_150614902-stock-photo-unusual-cinema-concept-3d-illustration.jpg'),
                        Positioned(
                          top: 16,
                          left: 16,
                          child: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: background.withOpacity(0.7), // Customize the circle background color here
                            ),
                            padding: const EdgeInsets.all(8),
                            child: IconButton(
                              icon: const Icon(Icons.arrow_back),
                              color: text, // Customize the icon color here
                              onPressed: () {
                                Navigator.pop(context);
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "${streamModel.title} (${streamModel.year}) [${capitalizeFirst(streamModel.type)}]",
                    style: const TextStyle(
                      color: text,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    streamModel.overview,
                    style: const TextStyle(
                      color: text,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Trailer:',
                    style: TextStyle(
                        color: text,
                        fontSize: 16,
                        fontWeight: FontWeight.bold
                    ),
                  ),
                  GestureDetector(
                    onTap: () {launchURL(streamModel.youtubeTrailerLink);},
                    child: Text(
                      streamModel.youtubeTrailerLink,
                      style: const TextStyle(
                        decoration: TextDecoration.underline,
                        color: text,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Cast:',
                    style: TextStyle(
                        color: text,
                        fontSize: 16,
                        fontWeight: FontWeight.bold
                    ),
                  ),
                  Text(
                    streamModel.cast.join(', '),
                    style: const TextStyle(
                      color: text,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 16),
                  if (streamModel.sources != null)
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: streamModel.sources!.length,
                      itemBuilder: (context, index) {
                        final source = streamModel.sources![index];
                        return Card(
                          elevation: 4,
                          margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 1),
                          child: InkWell( // Wrap the Card in an InkWell to make it tappable
                            onTap: () {
                              if (source.types.isNotEmpty && source.types.first.link.isNotEmpty) {
                                launchURL(source.types.first.link);
                              }
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Text(
                                    capitalizeFirst(source.platform),
                                    style: const TextStyle(
                                      color: text,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  for (var type in source.types)
                                    Text(
                                      handleType(type.type, type.quality),
                                      style: const TextStyle(
                                        color: text,
                                        fontSize: 16,
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                ],
              ),
            ),
          )
        )
      ]
    );
  }
}
