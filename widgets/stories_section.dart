import 'package:flutter/material.dart';
import '../models/story_model.dart';
import 'create_story_card.dart';
import 'story_card.dart';

class StoriesSection extends StatelessWidget {
  const StoriesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final stories = StoryModel.sampleStories;

    return SizedBox(
      height: 220,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
        itemCount: stories.length + 1,
        separatorBuilder: (context, index) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          if (index == 0) {
            return const CreateStoryCard();
          }
          return StoryCard(story: stories[index - 1]);
        },
      ),
    );
  }
}
