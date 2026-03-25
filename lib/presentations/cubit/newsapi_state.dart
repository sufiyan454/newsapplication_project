part of 'newsapi_cubit.dart';

@immutable
sealed class NewsapiState {}

final class NewsapiInitial extends NewsapiState {}

class newsloading extends NewsapiState {}

class newsloaded extends NewsapiState {
  final NewsModel news;

  newsloaded({required this.news});
}

class NewsError extends NewsapiState {
  final String message;

  NewsError(this.message);
}