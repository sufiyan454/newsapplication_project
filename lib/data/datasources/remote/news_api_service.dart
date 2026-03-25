import 'dart:convert';
import 'package:http/http.dart' as http;

import '../../../core/constants/api_constant.dart';
import '../../models/newsmodel.dart';


class NewsApiService {
  Future<NewsModel> fetchTopHeadlines({String country = 'us'}) async {
    final response = await http.get(
      Uri.parse(ApiConstants.topheadlines(country)),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return NewsModel.fromJson(data);
    } else {
      throw Exception("Failed to load news: ${response.statusCode}");
    }
  }
}