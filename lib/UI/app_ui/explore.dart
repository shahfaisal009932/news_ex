import 'package:flutter/material.dart';
import 'package:news_app/models/NewsChannelsHeadlinesModel.dart';
import 'package:news_app/models/view_model/news_view_model.dart';

class Explore extends StatefulWidget {
  const Explore({super.key});

  @override
  State<Explore> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<Explore> {
  final NewsViewModel newsViewModel = NewsViewModel();
  bool isExclusive = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        title: const Text("Explore", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        leading: const Icon(Icons.arrow_back, color: Colors.black),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: Icon(Icons.notifications_none, color: Colors.black),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔎 Search bar
            TextField(
              decoration: InputDecoration(
                hintText: "Let’s see what happened today",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 0,
                  horizontal: 12,
                ),
              ),
            ),
            const SizedBox(height: 20),

            // 📢 Heading
            const Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: "Read More ",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  TextSpan(
                    text: "News",
                    style: TextStyle(
                      color: Colors.blue,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextSpan(
                    text: " and See What Happen On ",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  TextSpan(
                    text: "Another World",
                    style: TextStyle(
                      color: Colors.blue,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // 🟦 Toggle buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isExclusive
                          ? Colors.blue
                          : Colors.grey[200],
                      foregroundColor: isExclusive
                          ? Colors.white
                          : Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    onPressed: () {
                      setState(() {
                        isExclusive = true;
                      });
                    },
                    child: const Text("Exclusive"),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: !isExclusive
                          ? Colors.blue
                          : Colors.grey[200],
                      foregroundColor: !isExclusive
                          ? Colors.white
                          : Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    onPressed: () {
                      setState(() {
                        isExclusive = false;
                      });
                    },
                    child: const Text("Live"),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // 📰 News List
            Expanded(
              child: FutureBuilder<NewsChannelsHeadlinesModel>(
                future: newsViewModel.fetchCategoryNewsApi(
                  "technology",
                ), // yaha category change kar sakte ho
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    return Center(child: Text("Error: ${snapshot.error}"));
                  } else if (!snapshot.hasData ||
                      snapshot.data!.articles!.isEmpty) {
                    return const Center(child: Text("No news found"));
                  } else {
                    var articles = snapshot.data!.articles!;
                    return ListView.builder(
                      itemCount: articles.length,
                      itemBuilder: (context, index) {
                        var article = articles[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // 📷 Image
                              ClipRRect(
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(16),
                                ),
                                child: Image.network(
                                  article.urlToImage!,
                                  height: 180,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(12),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // 📌 Tags
                                    Row(
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 8,
                                            vertical: 4,
                                          ),
                                          margin: const EdgeInsets.only(
                                            right: 8,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Colors.grey[200],
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                          ),
                                          child: const Text("Nature"),
                                        ),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 8,
                                            vertical: 4,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Colors.grey[200],
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                          ),
                                          child: const Text("Astronomical"),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 10),

                                    // 📰 Title
                                    Text(
                                      article.title ?? "",
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 8),

                                    // 🔗 Source + Date + Likes + Comments
                                    Row(
                                      children: [
                                        Text(
                                          article.source?.name ?? "Unknown",
                                          style: const TextStyle(
                                            color: Colors.grey,
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        Text(
                                          article.publishedAt?.substring(
                                                0,
                                                10,
                                              ) ??
                                              "",
                                          style: const TextStyle(
                                            color: Colors.grey,
                                          ),
                                        ),
                                        const Spacer(),
                                        const Icon(
                                          Icons.favorite,
                                          size: 18,
                                          color: Colors.red,
                                        ),
                                        const SizedBox(width: 4),
                                        const Text("4.2M"),
                                        const SizedBox(width: 12),
                                        const Icon(
                                          Icons.comment,
                                          size: 18,
                                          color: Colors.grey,
                                        ),
                                        const SizedBox(width: 4),
                                        const Text("502K"),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
