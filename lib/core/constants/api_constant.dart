

class ApiConstants {
  static const String baseUrl = 'https://newsapi.org/v2';
  static const String apiKey = '537c1a2580df4806a465d4ec8fda5cc8';
  static String topheadlines(String country) =>
      '$baseUrl/top-headlines?country=$country&apiKey=$apiKey';
}