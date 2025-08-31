class NewsChannelsHeadlinesModel {
  String? status;
  int? totalResults;
  List<Articles>? articles;

  NewsChannelsHeadlinesModel({this.status, this.totalResults, this.articles});

  factory NewsChannelsHeadlinesModel.fromJson(Map<String, dynamic> json) {
    return NewsChannelsHeadlinesModel(
      status: json['status'],
      totalResults: json['totalResults'],
      articles: (json['articles'] as List)
          .map((article) => Articles.fromJson(article))
          .toList(),
    );
  }
}

class Articles {
  Source? source;
  String? author;
  String? title;
  String? description;
  String? url;
  String? urlToImage;
  String? publishedAt;
  String? content;

  Articles({
    this.source,
    this.author,
    this.title,
    this.description,
    this.url,
    this.urlToImage,
    this.publishedAt,
    this.content,
  });

  factory Articles.fromJson(Map<String, dynamic> json) {
    return Articles(
      source: Source.fromJson(json['source']),
      author: json['author'] ?? "Unknown",
      title: json['title'] ?? "",
      description: json['description'] ?? "",
      url: json['url'],
      urlToImage:
          json['urlToImage'] ??
          "https://developers.elementor.com/docs/assets/img/elementor-placeholder-image.png", // default image
      publishedAt: json['publishedAt'],
      content: json['content'] ?? "",
    );
  }
}

class Source {
  String? id;
  String? name;

  Source({this.id, this.name});

  factory Source.fromJson(Map<String, dynamic> json) {
    return Source(id: json['id'], name: json['name']);
  }
}
