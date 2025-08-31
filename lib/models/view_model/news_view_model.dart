import 'package:news_app/models/NewsChannelsHeadlinesModel.dart';

import 'dart:convert';
import 'package:http/http.dart' as http;

class NewsViewModel {
  final String apiKey = "3a6873ac84d840bd90375ab3db2eb9b1";
  final String baseUrl = "https://newsapi.org/v2";

  /// 🔹 Top Headlines
  Future<NewsChannelsHeadlinesModel> fetchNewsChannelHeadlinesApi() async {
    final url = Uri.parse("$baseUrl/top-headlines?country=us&apiKey=$apiKey");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      return NewsChannelsHeadlinesModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Failed to load headlines");
    }
  }

  /// 🔹 Category News
  Future<NewsChannelsHeadlinesModel> fetchCategoryNewsApi(
    String category,
  ) async {
    final url = Uri.parse(
      "$baseUrl/top-headlines?country=us&category=$category&apiKey=$apiKey",
    );
    final response = await http.get(url);

    if (response.statusCode == 200) {
      return NewsChannelsHeadlinesModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Failed to load $category news");
    }
  }

  /// 🔹 Search News
  Future<NewsChannelsHeadlinesModel> fetchSearchNewsApi(String query) async {
    final url = Uri.parse("$baseUrl/everything?q=$query&apiKey=$apiKey");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      return NewsChannelsHeadlinesModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Failed to search news");
    }
  }
}
