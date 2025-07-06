import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:kccs_learning_app/add_videos.dart';
import 'package:kccs_learning_app/widgets/video_tile.dart';

import '../../commons/constants.dart';
import '../../models/subject_model.dart';
import '../../utils/yt_thumbnail.dart';
import '../../widgets/subject_chip.dart';
import '../../widgets/video_card.dart';
import '../video_page.dart';
import 'explore_tab.dart';

class HomeTabPage extends StatefulWidget {
  const HomeTabPage({super.key});

  @override
  State<HomeTabPage> createState() => _HomeTabPageState();
}

class _HomeTabPageState extends State<HomeTabPage> {
  late Subject _selectedSubject;

  @override
  void initState() {
    super.initState();
    _selectedSubject = demoSubjects.first; // Default selection
  }

  @override
  Widget build(BuildContext context) {
    // Filter videos by selected subject
    final filteredVideos = demoVideos
        .where((video) => video.subjectId == _selectedSubject.subjectId)
        .toList();

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Hello,",
                      style: TextStyle(color: Colors.black, fontSize: 16),
                    ),
                    Text(
                      "Khushi Bulsari",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: const [
                    Icon(Icons.shopping_cart_outlined, color: Colors.black),
                    SizedBox(width: 16),
                    Icon(Icons.settings_outlined, color: Colors.black),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Search Bar
            TextField(
              decoration: InputDecoration(
                hintText: "Search for Topic Name",
                hintStyle: const TextStyle(color: Colors.black87),
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Banner
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.pink[100],
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "What would you like to learn today?",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        ElevatedButton(
                          onPressed: () {
                            final subject = _selectedSubject; // or whichever subject is currently shown
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => AddVideoPage()));
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.amber,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text("Get Started"),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Icon(Icons.laptop_mac, size: 60),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Subjects
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Subjects",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () {
                    final subject = _selectedSubject; // or whichever subject is currently shown
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ExploreTabPage(initialSubject: subject),
                      ),
                    );
                  },
                  child: const Text(
                    "See All",
                    style: TextStyle(color: Colors.blue),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: demoSubjects.map((subject) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: SubjectChip(
                      label: subject.title,
                      selected: _selectedSubject.subjectId == subject.subjectId,
                      onTap: () {
                        setState(() {
                          _selectedSubject = subject;
                        });
                      },
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              height: 200,
              child: filteredVideos.isEmpty
                  ? const Center(child: Text("No videos available"))
                  : ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: filteredVideos.length > 3
                          ? 3
                          : filteredVideos.length,
                      itemBuilder: (context, index) {
                        final video = filteredVideos[index];
                        return Padding(
                          padding: const EdgeInsets.only(right: 12),
                          child: GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => VideoPlayerPage(
                                    selectedVideo: video,
                                    allVideosInChapter: filteredVideos,
                                  ),
                                ),
                              );
                            },
                            child: VideoCard(
                              title: video.title,
                              tutor: video.tags.firstOrNull ?? 'Tutor',
                              rating: video.isPaid ? 4.5 : 5.0,
                              color: Colors.orangeAccent,
                              thumbnailUrl: getYoutubeThumbnail(video.videoUrl),
                              isPaid: video.isPaid,
                            ),
                          ),
                        );
                      },
                    ),
            ),

            // Free Videos
            // Free Videos Section
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                const Text(
                  "Free Videos",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () {},
                  child: Text("See All", style: TextStyle(color: Colors.blue)),
                ),
              ],
            ),
            const SizedBox(height: 12),

            SizedBox(
              //height: 200, // Adjust height as needed
              child: Builder(
                builder: (context) {
                  final freeVideos = demoVideos
                      .where(
                        (video) =>
                            // video.subjectId == _selectedSubject.subjectId &&
                            !video.isPaid,
                      )
                      .take(3)
                      .toList();

                  if (freeVideos.isEmpty) {
                    return const Center(
                      child: Text("No free videos available"),
                    );
                  }

                  return ListView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: freeVideos.length,
                    itemBuilder: (context, index) {
                      final video = freeVideos[index];
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => VideoPlayerPage(
                                selectedVideo: video,
                                allVideosInChapter: filteredVideos,
                              ),
                            ),
                          );
                        },
                        child: VideoTile(video: video),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
