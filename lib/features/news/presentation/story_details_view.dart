import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../domain/entities/story.dart';

class StoryDetailsView extends StatelessWidget {
  const StoryDetailsView({super.key, required this.story});

  final Story story;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('story'.tr)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              story.title,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 12),
            Text('byAuthor'.tr+' '+story.by),
            const SizedBox(height: 8),
            Text(story.score.toString()+' '+'points'.tr+', '+story.commentCount.toString()+' '+'comments'.tr),
            const SizedBox(height: 8),
            Text('posted '+_formatDate(story.time)),
            if (story.url != null) ...[
              const SizedBox(height: 8),
              Text(story.url!),
            ],
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime time) {
    return time.day.toString()+'/'+time.month.toString()+'/'+time.year.toString();
  }
}
