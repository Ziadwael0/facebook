import '../core/app_assets.dart';

class StoryModel {
  final String userImage;
  final String storyImage;

  const StoryModel({
    required this.userImage,
    required this.storyImage,
  });

  static const List<StoryModel> sampleStories = [
    StoryModel(
      userImage: AppAssets.story1Avatar,
      storyImage: AppAssets.story1,
    ),
    StoryModel(
      userImage: AppAssets.story2Avatar,
      storyImage: AppAssets.story2,
    ),
    StoryModel(
      userImage: AppAssets.story3Avatar,
      storyImage: AppAssets.story3,
    ),
    StoryModel(
      userImage: AppAssets.story1Avatar,
      storyImage: AppAssets.story1,
    ),
  ];
}
