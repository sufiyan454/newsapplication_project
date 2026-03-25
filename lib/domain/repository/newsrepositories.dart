

import '../../data/datasources/remote/news_api_service.dart';
import '../../data/models/newsmodel.dart';

class Newsrepositories {
  final NewsApiService apiService;
  Newsrepositories({required this.apiService});

  Future<NewsModel> getTopHeadlines({String country = 'us'}) {
    return apiService.fetchTopHeadlines(country: country);
  }
}