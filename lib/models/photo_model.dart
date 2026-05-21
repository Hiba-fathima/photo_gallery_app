class PhotoModel {
  final String id;
  final String author;
  final String imageUrl;

  PhotoModel({
    required this.id,
    required this.author,
    required this.imageUrl,
  });

  factory PhotoModel.fromJson(Map<String, dynamic> json) {
    return PhotoModel(
      id: json['id'],
      author: json['author'],
      imageUrl: json['download_url'],
    );
  }
}