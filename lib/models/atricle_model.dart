class AtricleModel {
  final String title;
  final String? urlToImage;
  final String publishedAt;

  new({
    required this.title,
    required this.urlToImage,
    required this.publishedAt,
  });

  factory AtricleModel.fromJson(Map<String, dynamic> jsonData) {
    return AtricleModel(
      title: jsonData['title'],
      urlToImage: jsonData['urlToImage'],
      publishedAt: jsonData['publishedAt'],
    );
  }
}
