class Story {
  const Story({
    required this.id,
    required this.title,
    required this.by,
    required this.score,
    required this.time,
    required this.commentCount,
    this.url,
  });

  final int id;
  final String title;
  final String by;
  final int score;
  final DateTime time;
  final int commentCount;
  final String? url;
}
