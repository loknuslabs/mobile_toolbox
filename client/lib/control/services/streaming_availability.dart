import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:http/http.dart';

import '../../model/stream_response_model.dart';

/// baseURL: https://streaming-availability.p.rapidapi.com/v2
/// endpoint: /search/title?title=[nameOfMovie/TVShow]&country=us&output_language=en

class StreamApiService {
  String baseURL = "https://streaming-availability.p.rapidapi.com/v2/search/title?";

  Future<List<StreamResponseModel>> getStreamingInfo(String title,
      String country, String appKey) async {

    Map<String,String> headers = {
      'X-RapidAPI-Key': appKey,
      'X-RapidAPI-Host': "streaming-availability.p.rapidapi.com"
    };

    String endpoint = "${baseURL}title=$title&country=$country&output_language=en";

    // temp json
    // String jsonPath = "/Users/tsbudd/Documents/Github/mobile_toolbox/client/lib/control/services";
    // String jsonData = await rootBundle.loadString('$jsonPath/temp_stream_response.json');
    // Map<String, dynamic> jsonMap = jsonDecode(jsonData);

    // if (jsonData.contains('result')){
    //   final List result = jsonMap['result'];
    //   return result.map(((e) => StreamResponseModel.fromJSON(e))).toList();
    // }
    // throw Exception();


    Response response = await get(Uri.parse(endpoint), headers: headers);
    if (response.statusCode == 200){
      final List result = jsonDecode(response.body)['result'];
      // print("result: ${result[0]['title']}");

      return result.map(((e) => StreamResponseModel.fromJSON(e))).toList();
    }else{
      logger.e("error: ${response.statusCode}");
      throw Exception(response.reasonPhrase);
    }
  }
}