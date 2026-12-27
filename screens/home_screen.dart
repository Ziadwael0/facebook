import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../core/app_assets.dart';
import '../core/app_colors.dart';
import '../models/post_model.dart';
import '../widgets/create_post_section.dart';
import '../widgets/post_card.dart';
import '../widgets/stories_section.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = '/home';

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 6, vsync: this);
    _tabController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Widget _buildTabIcon(String assetPath, int tabIndex, double size) {
    final isSelected = _tabController.index == tabIndex;
    return SvgPicture.asset(
      assetPath,
      width: size,
      height: size,
      colorFilter: ColorFilter.mode(
        isSelected ? AppColors.blue : AppColors.gray,
        BlendMode.srcIn,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        titleSpacing: 14,
        title: Image.asset(
          AppAssets.facebookWordmark,
          height: 28,
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Image.asset(
              AppAssets.plusIcon,
              width: 24,
              height: 24,
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: Image.asset(
              AppAssets.searchIcon,
              width: 22,
              height: 22,
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: Image.asset(
              AppAssets.messengerIcon,
              width: 22,
              height: 22,
            ),
          ),
          const SizedBox(width: 4),
        ],
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: AppColors.blue,
          indicatorWeight: 2,
          indicatorSize: TabBarIndicatorSize.tab,
          dividerColor: AppColors.gray,
          overlayColor: WidgetStateProperty.all(Colors.transparent),
          tabs: [
            Tab(icon: _buildTabIcon(AppAssets.homeIcon, 0, 24)),
            Tab(icon: _buildTabIcon(AppAssets.reelsIcon, 1, 26)),
            Tab(icon: _buildTabIcon(AppAssets.storeIcon, 2, 24)),
            Tab(icon: _buildTabIcon(AppAssets.profileIcon, 3, 26)),
            Tab(icon: _buildTabIcon(AppAssets.notificationIcon, 4, 24)),
            const Tab(
              icon: CircleAvatar(
                radius: 15,
                backgroundImage: AssetImage(AppAssets.userProfile),
              ),
            ),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildHomeFeed(),
          const Center(child: Text('Watch')),
          const Center(child: Text('Marketplace')),
          const Center(child: Text('Profile')),
          const Center(child: Text('Notifications')),
          const Center(child: Text('Menu')),
        ],
      ),
    );
  }

  Widget _buildHomeFeed() {
    return ListView(
      children: [
        const CreatePostSection(),
        const Divider(
          height: 1,
          thickness: 1.5,
          color: AppColors.gray,
        ),
        const StoriesSection(),
        const Divider(
          height: 1,
          thickness: 1.5,
          color: AppColors.gray,
        ),
        ...PostModel.samplePosts.map((post) => PostCard(post: post)),
      ],
    );
  }
}
