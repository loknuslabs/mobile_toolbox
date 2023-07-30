import 'dart:convert';

import 'package:http/http.dart';

import '../../model/stream_response_model.dart';

/// baseURL: https://streaming-availability.p.rapidapi.com/v2
/// endpoint: /search/title?title=[nameOfMovie/TVShow]&country=us&output_language=en

class StreamApiService {
  String baseURL = "https://streaming-availability.p.rapidapi.com/v2/search/title?";

  Future<List<StreamResponseModel>> getStreamingInfo(String title,
      String country, String appKey) async {

    String endpoint = "${baseURL}title=$title&country=${country}output_language=en";
    Response response = await get(Uri.parse(endpoint));
    if (response.statusCode == 200){
      final List result = jsonDecode(response.body)['result'];

      return result.map(((e) => StreamResponseModel.fromJSON(e))).toList();
    }else{
      throw Exception(response.reasonPhrase);
    }
  }
}