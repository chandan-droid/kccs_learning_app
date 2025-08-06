import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:provider/provider.dart';

import '../../commons/colors.dart';
import '../../providers/auth_controller.dart';
import '../../providers/category_provider.dart';
import '../../providers/search_query_provider.dart';
import '../../providers/search_result_page.dart';
import '../../providers/subject_provider.dart';
import '../../providers/user_controller.dart';
import '../../providers/video_provider.dart';
import '../alphabet_page.dart';
import '../course_category_dialog.dart';

class HomeTabPage extends StatefulWidget {
  const HomeTabPage({super.key});

  @override
  State<HomeTabPage> createState() => _HomeTabPageState();
}

class _HomeTabPageState extends State<HomeTabPage> {
  final items = [
    {
      'label': 'Vocabulary',
      'icon': Icons.menu_book,
      'route': '/vocabulary',
    },
    {
      'label': 'Kanji',
      'icon': FontAwesomeIcons.language,
      'route': '/kanji',
    },
    {
      'label': 'Alphabets',
      'icon': Icons.sort_by_alpha,
      'route': '/alphabets',
    },
    {
      'label': 'Conversation',
      'icon': FontAwesomeIcons.comments,
      'route': '/conversation',
    },
    {
      'label': 'Grammar',
      'icon': Icons.text_snippet,
      'route': '/grammar',
    },
    {
      'label': 'Test Vocabulary',
      'icon': FontAwesomeIcons.circleQuestion,
      'route': '/test-vocabulary',
    },
  ];


  final List<String> levels = ['N5', 'N4', 'N3', 'N2', 'N1'];

  final Map<String, String> levelSubtitles = {
    'N5': 'For the beginners',
    'N4': 'Basic japanese',
    'N3': 'Welcome to Japan',
    'N2': 'You are a professional',
    'N1': 'Hi seniors',
  };

  final userController = Get.find<UserController>();
  final authController = Get.find<AuthController>();

  @override
  void initState() {
    super.initState();
    Future.microtask(() async {
      final subjectProvider = Provider.of<SubjectProvider>(context, listen: false);
      final videoProvider = Provider.of<VideoProvider>(context, listen: false);
      await subjectProvider.fetchSubjects();
      await videoProvider.fetchAllVideos();

      if (subjectProvider.subjects.isNotEmpty) {
        final subject = subjectProvider.selectedSubject ?? subjectProvider.subjects.first;
        subjectProvider.setSelectedSubject(subject);
        await videoProvider.fetchBySubjectId(subject.subjectId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Consumer2<VideoProvider, SubjectProvider>(
      builder: (context, videoProvider, subjectProvider, _) {
        final selectedSubject = subjectProvider.selectedSubject;

        return Scaffold(
          backgroundColor: isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
          body: RefreshIndicator(
            onRefresh: () async {
              await subjectProvider.fetchSubjects();
              await videoProvider.fetchAllVideos();
              if (subjectProvider.subjects.isNotEmpty) {
                final subject = selectedSubject ?? subjectProvider.subjects.first;
                subjectProvider.setSelectedSubject(subject);
                await videoProvider.fetchBySubjectId(subject.subjectId);
              }
            },
            child: CustomScrollView(
              slivers: [
                // Sliver App Bar (Collapsing)
                SliverAppBar(
                  pinned: false,
                  expandedHeight: 160,
                  backgroundColor: isDark ? AppColors.backgroundDark : AppColors.primary,
                  flexibleSpace: FlexibleSpaceBar(
                    background: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        // Gradient background
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                AppColors.primary.withOpacity(0.95),
                                AppColors.primary.withOpacity(0.85),
                              ],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                            ),
                          ),
                        ),



                        // Greeting + search bar
                        Positioned(
                          top: 60,
                          left: 16,
                          right: 16,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Obx(() {
                                    final name = userController.userData.value?.name;
                                    return Text(
                                      name != null && name.isNotEmpty ? 'Welcome, $name!' : 'Welcome! 👋',
                                      style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                                    );
                                  }),
                                  GestureDetector(
                                    onTap: () {
                                      // Navigate to profile page or open drawer
                                      Navigator.pushNamed(context, '/profile');
                                    },
                                    child: CircleAvatar(
                                      backgroundColor: Colors.white,
                                      radius: 20,
                                      child: Icon(Icons.person, color: AppColors.primary),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 26),
                              Material(
                                elevation: 4,
                                borderRadius: BorderRadius.circular(12),
                                child: TextField(
                                  decoration: InputDecoration(
                                    hintText: "Search for Topic Name",
                                    hintStyle: TextStyle(color: AppColors.textSecondaryLight),
                                    prefixIcon: Icon(Icons.search, color: AppColors.accent),
                                    filled: true,
                                    fillColor: Colors.white,
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: BorderSide.none,
                                    ),
                                    contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                                  ),
                                  onSubmitted: (value) {
                                    if (value.trim().isNotEmpty) {
                                      final videoProvider = Provider.of<VideoProvider>(context, listen: false);
                                      final searchProvider = Provider.of<SearchQueryProvider>(context, listen: false);
                                      searchProvider.setVideos(videoProvider.allVideos);
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) => VideoSearchResultsPage(query: value.trim()),
                                        ),
                                      );
                                    }
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                SliverToBoxAdapter(child: SizedBox(height: 20)),

                //Carousel Slider
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: CarouselSlider(
                      options: CarouselOptions(height: 180, autoPlay: true, enlargeCenterPage: true),
                      items: [
                        'assets/images/carousal_1.png',
                        'assets/images/carousal_2.png',
                        'assets/images/carousal_3.png',
                      ].map((i) {
                        return ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(i, fit: BoxFit.cover, width: double.infinity),
                        );
                      }).toList(),
                    ),
                  ),
                ),

                // Categories Grid
                SliverPadding(
                  padding: const EdgeInsets.all(16),
                  sliver: SliverGrid(
                    delegate: SliverChildBuilderDelegate(
                          (context, index) {
                        final item = items[index];
                        return Column(
                          children: [
                            GestureDetector(

                              child: Container(
                                width: 70,
                                height: 70,
                                decoration: BoxDecoration(
                                  color: isDark ? AppColors.iconBackgroundDark : AppColors.iconBackgroundLight,
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: isDark ? AppColors.shadowDark : AppColors.shadowLight,
                                      blurRadius: 6,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Center(
                                  child: item['icon'] is IconData
                                      ? Icon(item['icon'] as IconData)
                                      : FaIcon(item['icon'] as IconData),
                                ),
                              ),
                              onTap: () {
                                final route = item['route'] as String;
                                Navigator.pushNamed(context, route);
                              },
                            ),
                            const SizedBox(height: 8),
                            Text(
                              item['label'] as String,
                              textAlign: TextAlign.center,
                              style: TextStyle(color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight),
                            ),
                          ],
                        );
                      },
                      childCount: items.length,
                    ),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 0.9,
                    ),
                  ),
                ),

                // Courses Title
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    child: Text(
                      "Courses",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                      ),
                    ),
                  ),
                ),

                // Course Levels List
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                        (context, index) {
                      final level = levels[index];
                      final subtitle = levelSubtitles[level] ?? '';

                      return Container(
                        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              isDark ? AppColors.cardGradientStartDark : AppColors.cardGradientStartLight,
                              isDark ? AppColors.cardGradientEndDark : AppColors.cardGradientEndLight,
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
                        ),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: AppColors.primary,
                            child: Icon(
                              Icons.book,
                              color: isDark ? AppColors.cardBackgroundDark : AppColors.cardBackgroundLight,
                            ),
                          ),
                          title: Text(
                            "JLPT $level Lessons",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
                            ),
                          ),
                          subtitle: Text(
                            subtitle,
                            style: TextStyle(
                              fontSize: 13,
                              color: isDark ? Colors.grey[300] : Colors.grey[800],
                            ),
                          ),
                          trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                          onTap: () async {
                            final provider = Provider.of<CategoryProvider>(context, listen: false);
                            await provider.fetchCategories();

                            // Navigate to the category content page
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => CourseCategoryPage(level: level,),
                              ),
                            );
                          },
                        ),
                      );
                    },
                    childCount: levels.length,
                  ),
                )                ],
            ),
          ),
        );
      },
    );
  }
}

Future<String?> showJLPTLevelDialog(BuildContext context, String category) {
  final levels = ['N5', 'N4', 'N3', 'N2', 'N1'];

  return showDialog<String>(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: Text('Select Level for $category'),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView(
            shrinkWrap: true,
            children: levels.map((level) {
              return ListTile(
                title: Text(level),
                onTap: () {
                  Navigator.pop(context, level); // return the selected level
                },
              );
            }).toList(),
          ),
        ),
      );
    },
  );
}
