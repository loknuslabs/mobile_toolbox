
class StreamResponseModel {
  final String title;
  final String type;
  final String overview;
  final int year;
  List<String>? cast;
  String? backdropURL;
  String? youtubeTrailerLink;
  List<StreamingSource>? sources;

  StreamResponseModel({
    required this.title,
    required this.type,
    required this.overview,
    required this.year,
    this.cast,
    this.backdropURL,
    this.youtubeTrailerLink,
    this.sources});

  factory StreamResponseModel.fromJSON(Map<String, dynamic> json){
    List<StreamingSource> sourceList = [];

    // Iterate through the keys of the "us" map to get the streaming service names
    Map<String, dynamic> usStreamingInfo = json['streamingInfo']['us'];
    usStreamingInfo.forEach((serviceName, serviceData) {
      sourceList.add(StreamingSource.fromJSON(serviceData, serviceName));
    });
    
    return StreamResponseModel(
      title: json['title'],
      type: json['type'],
      overview: json['overview'],
      year: json['year'],
      cast: json['cast'],
      backdropURL: json['backdropURLs']['original'],
      youtubeTrailerLink: json['youtubeTrailerVideoLink'],
      sources: sourceList
    );
  }
}

class StreamingSource{
  final String platform;
  final List<StreamingType> types;

  StreamingSource({
    required this.platform,
    required this.types,});

  factory StreamingSource.fromJSON(List<Map<String, dynamic>> json, String provider){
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
        type: json['type'],
        link: json['link'],
        quality: json['quality']
    );
  }
}