import 'dart:convert';
import 'package:http/http.dart' as http;

Future<List<dynamic>> fetchCategoryNewsApi(String category) async {
  final url =
      "https://newsapi.org/v2/top-headlines?country=us&category=$category&apiKey=3a6873ac84d840bd90375ab3db2eb9b1";

  final response = await http.get(Uri.parse(url));

  if (response.statusCode == 200) {
    final data = json.decode(response.body);
    return data["articles"]; // list of news
  } else {
    throw Exception("Failed to load news");
  }
}
