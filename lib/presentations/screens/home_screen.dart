import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/datasources/remote/news_api_service.dart';
import '../../data/models/newsmodel.dart';
import '../../domain/repository/newsrepositories.dart';
import '../cubit/newsapi_cubit.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final NewsApiService apiService = NewsApiService();

    final Newsrepositories repository = Newsrepositories(
      apiService: apiService,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Top Business News',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: BlocProvider(
        // 3️⃣ Provide the cubit with the repository
        create: (context) => NewsapiCubit(repository)..loadTopHeadlines(),
        child: BlocBuilder<NewsapiCubit, NewsapiState>(
          builder: (context, state) {
            if (state is newsloading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is newsloaded) {
              final List<Article> articles = state.news.articles;

              return ListView.builder(
                padding: const EdgeInsets.all(8),
                itemCount: articles.length,
                itemBuilder: (context, index) {
                  final article = articles[index];
                  return Card(
                    color: Colors.amber,
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(15),
                      onTap: () {
                        print('Clicked: ${article.title}');
                      },
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (article.urlToImage != null)
                            ClipRRect(
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(15),
                              ),
                              child: Image.network(
                                article.urlToImage!,
                                height: 200,
                                width: double.infinity,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                    Container(
                                      height: 200,
                                      color: Colors.grey,
                                      child: const Center(
                                        child: Icon(
                                          Icons.broken_image,
                                          size: 50,
                                        ),
                                      ),
                                    ),
                              ),
                            ),
                          Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Text(
                              article.title,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12.0,
                            ),
                            child: Text(
                              article.description ?? 'No description available',
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                        ],
                      ),
                    ),
                  );
                },
              );
            } else if (state is NewsError) {
              return Center(
                child: Text(
                  state.message,
                  style: const TextStyle(color: Colors.red, fontSize: 16),
                ),
              );
            }

            return const Center(child: Text("No data available"));
          },
        ),
      ),
    );
  }
}