import '../../domain/entities/joke.dart';

class JokeModel extends Joke {
  JokeModel({
    required super.id,
    required super.iconUrl,
    required super.value,
    required super.url,
  });

  factory JokeModel.fromJson(Map<String, dynamic> json) {
    return JokeModel(
      id: json['id'] ?? '',
      iconUrl: json['icon_url'] ?? '',
      value: json['value'] ?? '',
      url: json['url'] ?? '',
    );
  }
}
