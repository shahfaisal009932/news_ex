import 'package:flutter/material.dart';
//import 'package:news_app/UI/app_ui/home_page.dart';
import 'package:news_app/models/view_model/news_view_model.dart';
import 'package:news_app/models/NewsChannelsHeadlinesModel.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final NewsViewModel newsViewModel = NewsViewModel();
  List<String> categories = [
    "all",
    "politics",
    "sports",
    "technology",
    "fashion",
  ];
  String selectedCategory = "all";

  bool isSearching = false;
  String searchQuery = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// 🔹 Top Bar
              Row(
                children: [
                  const CircleAvatar(
                    radius: 25,
                    backgroundImage: AssetImage("assets/image/faisal.jpg"),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: !isSearching
                        ? const Text(
                            "Welcome Johan Richardson!",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          )
                        : TextField(
                            autofocus: true,
                            decoration: const InputDecoration(
                              hintText: "Search news...",
                              border: InputBorder.none,
                            ),
                            onSubmitted: (value) {
                              setState(() {
                                searchQuery = value;
                                isSearching = false;
                              });
                            },
                          ),
                  ),
                  IconButton(
                    icon: Icon(isSearching ? Icons.close : Icons.search),
                    onPressed: () {
                      setState(() {
                        isSearching = !isSearching;
                        if (!isSearching) searchQuery = "";
                      });
                    },
                  ),
                ],
              ),
              const SizedBox(height: 20),

              /// 🔹 Agar searchQuery hai → Search Results show
              if (searchQuery.isNotEmpty)
                FutureBuilder<NewsChannelsHeadlinesModel>(
                  future: newsViewModel.fetchSearchNewsApi(searchQuery),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (snapshot.hasError) {
                      return Center(child: Text("Error: ${snapshot.error}"));
                    } else if (!snapshot.hasData ||
                        snapshot.data!.articles == null ||
                        snapshot.data!.articles!.isEmpty) {
                      return const Center(child: Text("No results found"));
                    } else {
                      final articles = snapshot.data!.articles!;
                      return ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: articles.length,
                        itemBuilder: (context, index) {
                          final news = articles[index];
                          return ListTile(
                            leading: Image.network(
                              news.urlToImage ??
                                  "https://via.placeholder.com/100",
                              width: 80,
                              fit: BoxFit.cover,
                            ),
                            title: Text(news.title ?? "No Title"),
                            subtitle: Text(
                              news.description ?? "No Description",
                            ),
                          );
                        },
                      );
                    }
                  },
                )
              else
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// 🔹 Breaking News
                    const Text(
                      "Breaking News",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),

                    FutureBuilder<NewsChannelsHeadlinesModel>(
                      future: newsViewModel.fetchNewsChannelHeadlinesApi(),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        } else if (snapshot.hasError) {
                          return Center(
                            child: Text("Error: ${snapshot.error}"),
                          );
                        } else if (!snapshot.hasData ||
                            snapshot.data!.articles == null ||
                            snapshot.data!.articles!.isEmpty) {
                          return const Center(child: Text("No news found"));
                        } else {
                          final articles = snapshot.data!.articles!;
                          return SizedBox(
                            height: 200,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: articles.length,
                              itemBuilder: (context, index) {
                                final news = articles[index];
                                return Container(
                                  margin: const EdgeInsets.only(right: 12),
                                  width: 320,
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(16),
                                    child: Stack(
                                      alignment: Alignment.bottomLeft,
                                      children: [
                                        Image.network(
                                          news.urlToImage ??
                                              "https://via.placeholder.com/300",
                                          height: 200,
                                          width: double.infinity,
                                          fit: BoxFit.cover,
                                        ),
                                        Container(
                                          height: 200,
                                          decoration: const BoxDecoration(
                                            gradient: LinearGradient(
                                              begin: Alignment.bottomCenter,
                                              end: Alignment.topCenter,
                                              colors: [
                                                Colors.black54,
                                                Colors.transparent,
                                              ],
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(12),
                                          child: Text(
                                            news.title ?? "No Title",
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w600,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          );
                        }
                      },
                    ),

                    const SizedBox(height: 20),

                    /// 🔹 Categories Tabs
                    SizedBox(
                      height: 40,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: categories.length,
                        itemBuilder: (context, index) {
                          final category = categories[index];
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedCategory = category;
                              });
                            },
                            child: Container(
                              margin: const EdgeInsets.symmetric(horizontal: 6),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: selectedCategory == category
                                    ? Colors.blue
                                    : Colors.grey[200],
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                category.toUpperCase(),
                                style: TextStyle(
                                  color: selectedCategory == category
                                      ? Colors.white
                                      : Colors.black,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 16),

                    /// 🔹 Category News List
                    FutureBuilder<NewsChannelsHeadlinesModel>(
                      future: selectedCategory == "all"
                          ? newsViewModel.fetchNewsChannelHeadlinesApi()
                          : newsViewModel.fetchCategoryNewsApi(
                              selectedCategory,
                            ),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        } else if (snapshot.hasError) {
                          return Center(
                            child: Text("Error: ${snapshot.error}"),
                          );
                        } else if (!snapshot.hasData ||
                            snapshot.data!.articles == null ||
                            snapshot.data!.articles!.isEmpty) {
                          return const Center(child: Text("No news found"));
                        } else {
                          final articles = snapshot.data!.articles!;
                          return ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: articles.length,
                            itemBuilder: (context, index) {
                              final news = articles[index];
                              return ListTile(
                                leading: Image.network(
                                  news.urlToImage ??
                                      "https://via.placeholder.com/100",
                                  width: 80,
                                  fit: BoxFit.cover,
                                ),
                                title: Text(news.title ?? "No Title"),
                                subtitle: Text(
                                  news.description ?? "No Description",
                                ),
                              );
                            },
                          );
                        }
                      },
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
