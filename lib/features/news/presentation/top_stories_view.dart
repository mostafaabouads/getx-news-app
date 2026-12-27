import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'story_details_view.dart';
import 'top_stories_controller.dart';

class TopStoriesView extends GetView<TopStoriesController> {
  const TopStoriesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('appTitle'.tr)),
      body: Obx(() {
        if (controller.isLoading.value && controller.stories.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.error.value != null && controller.stories.isEmpty) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(controller.error.value!),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: controller.fetchTopStories,
                  child: Text('tryAgain'.tr),
                ),
              ],
            ),
          );
        }
        return Column(
          children: [
            if (controller.isLoading.value)
              const LinearProgressIndicator(),
            Expanded(
              child: RefreshIndicator(
                onRefresh: controller.fetchTopStories,
                child: ListView.builder(
                  itemCount: controller.stories.length,
                  itemBuilder: (context, index) {
                    final story = controller.stories[index];
                    return ListTile(
                      onTap: () => Get.to(() => StoryDetailsView(story: story)),
                      title: Text(
                        story.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      subtitle: Text('byAuthor'.tr+' '+story.by),
                      trailing: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(story.score.toString()+' '+'points'.tr),
                          Text(story.commentCount.toString()+' '+'comments'.tr),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}
