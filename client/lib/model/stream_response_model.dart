import 'package:logger/logger.dart';

var logger = Logger();

class StreamResponseModel {
  final String title;
  final String type;
  final String overview;
  final dynamic year;
  final String backdropURL;
  final String youtubeTrailerLink;
  final List<String> cast;
  List<StreamingSource>? sources;

  StreamResponseModel({
    required this.title,
    required this.type,
    required this.overview,
    required this.year,
    required this.backdropURL,
    required this.youtubeTrailerLink,
    required this.cast,
    required this.sources,
  });

  factory StreamResponseModel.fromJSON(Map<String, dynamic> json){
    List<StreamingSource> sourceList = [];

    List<String> castList = [];
    for (String cast in json['cast']){  castList.add(cast); }

    try{
      Map<String, dynamic> usStreamingInfo = json['streamingInfo']['us'];
      usStreamingInfo.forEach((serviceName, serviceData) {
        sourceList.add(StreamingSource.fromJSON(serviceData, serviceName));
      });
    }catch (e){
      logger.i('[${json['title']}] does not have any streaming options');
    }

    StreamResponseModel temp = StreamResponseModel(
      title: json['title'] ?? "",
      type: json['type'] ?? "",
      overview: json['overview'] ?? "",
      year: json['year'] ?? '${json['firstAirYear'].toString()} - ${json['lastAirYear'].toString()}' ?? 0,
      backdropURL: json['backdropURLs']['original'] ?? "",
      youtubeTrailerLink: json['youtubeTrailerVideoLink'] ?? "",
      cast: castList,
      sources: sourceList
    );
    
    return temp;
  }
}

class StreamingSource{
  final String platform;
  final List<StreamingType> types;

  StreamingSource({
    required this.platform,
    required this.types,});

  factory StreamingSource.fromJSON(List<dynamic> json, String provider){
    List<StreamingType> streamingTypes = [];

    for (Map<String, dynamic> type in json){
      streamingTypes.add( StreamingType.fromJSON(type));
    }

    return StreamingSource(
        platform: provider,
        types: streamingTypes
    );
  }
}

class StreamingType{
  final String type;
  final String link;
  final String quality;

  StreamingType({
    required this.type,
    required this.link,
    required this.quality,});

  factory StreamingType.fromJSON(Map<String, dynamic> json){
    return StreamingType(
        type: json['type'] ?? '',
        link: json['link'] ?? '',
        quality: json['quality'] ?? ''
    );
  }
}