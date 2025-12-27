import 'dart:convert';

import 'package:sparan/app/data/api/api_key.dart';
import 'package:sparan/app/data/models/news/news_model.dart';
import 'package:http/http.dart' as http;

class FetchNewsAPI {
  Future<List<Articles>?> processData() async {
    String url =
        "https://newsapi.org/v2/everything?q=ndrf&from=2022-07-20&sortBy=publishedAt&apiKey=$newsApiKey";

    var response = await http.get(Uri.parse(url));

    var jsonString = jsonDecode(response.body) as Map<String, dynamic>;
    NewsModel model = NewsModel.fromJson(jsonString);
    return model.articles;
  }
}


