class ScrappingResponseModel {
  final String title;
  final String url;

  ScrappingResponseModel({required this.title, required this.url});

  factory ScrappingResponseModel.fromJson(Map<String, dynamic> json) {
    return ScrappingResponseModel(
      title: json['title'],
      url: json['url'],
    );
  }
}