import '../core/app_assets.dart';

class PostModel {
  final String authorName;
  final String authorImage;
  final String timeAgo;
  final String postImage;

  const PostModel({
    required this.authorName,
    required this.authorImage,
    required this.timeAgo,
    required this.postImage,
  });

  static const List<PostModel> samplePosts = [
    PostModel(
      authorName: 'Route',
      authorImage: AppAssets.routeAvatar,
      timeAgo: '8h .',
      postImage: AppAssets.routePost,
    ),
    PostModel(
      authorName: 'Route',
      authorImage: AppAssets.routeAvatar,
      timeAgo: '8h .',
      postImage: AppAssets.routePost,
    ),
  ];
}
