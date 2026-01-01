class ArticleModel {
  String? author;
  String? title;
  String? description;
  String? urlTOImage;
  String? publishedAt;
  String? content;

  ArticleModel({
    this.author,
    this.title,
    this.description,
    this.urlTOImage,
    this.publishedAt,
    this.content
  });

  factory ArticleModel.fromJson(Map<String, dynamic> json)=> ArticleModel(
        author: json["author"],
        title: json["title"],
        description: json["description"],
        urlTOImage: json["urlToImage"],
        publishedAt: json["publishedAt"],
        content: json["content"]
    );
}
