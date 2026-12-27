import 'package:get/get.dart';

import '../domain/entities/story.dart';
import '../domain/repositories/stories_repository.dart';

class TopStoriesController extends GetxController {
  TopStoriesController(this._repository);

  final StoriesRepository _repository;

  final stories = <Story>[].obs;
  final isLoading = false.obs;
  final error = RxnString();

  @override
  void onInit() {
    super.onInit();
    fetchTopStories();
  }

  Future<void> fetchTopStories() async {
    isLoading.value = true;
    error.value = null;
    try {
      stories.value = await _repository.getTopStories();
    } catch (_) {
      if (stories.isEmpty) {
        error.value = 'could not load top stories';
      } else {
        Get.snackbar('Refresh failed', 'could not load the latest stories');
      }
    } finally {
      isLoading.value = false;
    }
  }
}
