import '../../domain/entities/story.dart';

class StoryModel extends Story {
  const StoryModel({
    required super.id,
    required super.title,
    required super.by,
    required super.score,
    required super.time,
    required super.commentCount,
    super.url,
  });

  factory StoryModel.fromJson(Map<String, dynamic> json) {
    return StoryModel(
      id: json['id'] as int,
      title: json['title'] as String,
      by: json['by'] as String,
      score: json['score'] as int,
      time: DateTime.fromMillisecondsSinceEpoch((json['time'] as int) * 1000),
      commentCount: json['descendants'] as int? ?? 0,
      url: json['url'] as String?,
    );
  }
}
