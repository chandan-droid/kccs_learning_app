import 'package:flutter/material.dart';
import '../../commons/constants.dart';
import '../../models/subject_model.dart';
import '../../models/chapter_model.dart';
import '../../models/video_model.dart';
import '../../utils/yt_thumbnail.dart';

class ExploreTabPage extends StatefulWidget {
  const ExploreTabPage({super.key, this.initialSubject});
  final Subject? initialSubject;

  @override
  State<ExploreTabPage> createState() => _ExploreTabPageState();
}

class _ExploreTabPageState extends State<ExploreTabPage> {
  late Subject selectedSubject;
  final Map<String, bool> expandedChapters = {};

  @override
  void initState() {
    super.initState();
    selectedSubject = widget.initialSubject ?? demoSubjects.first;
  }


  @override
  Widget build(BuildContext context) {
    final filteredChapters = demoChapters
        .where((chapter) => chapter.subjectId == selectedSubject.subjectId)
        .toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF4F5FE),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text("Explore by Subject", style: TextStyle(color: Colors.black)),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Subject Tabs
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: demoSubjects.map((subject) {
                  final isSelected = subject.subjectId == selectedSubject.subjectId;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(subject.title),
                      selected: isSelected,
                      selectedColor:Colors.amber,
                      onSelected: (_) => setState(() => selectedSubject = subject),
                      labelStyle: TextStyle(
                        color: isSelected ? Colors.black : Colors.grey[800],
                        fontWeight: FontWeight.w600,
                      ),
                      backgroundColor:  Colors.grey[200],
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 16),

            // Chapter List
            Expanded(
              child: filteredChapters.isEmpty
                  ? const Center(child: Text("No chapters available for this subject."))
                  : ListView.builder(
                itemCount: filteredChapters.length,
                itemBuilder: (context, index) {
                  final chapter = filteredChapters[index];
                  final isExpanded = expandedChapters[chapter.chapterId] ?? false;
                  final chapterVideos = demoVideos
                      .where((video) => video.chapterId == chapter.chapterId)
                      .toList();

                  return ExpansionTile(
                    key: PageStorageKey(chapter.chapterId),
                    initiallyExpanded: isExpanded,
                    onExpansionChanged: (expanded) {
                      setState(() => expandedChapters[chapter.chapterId] = expanded);
                    },
                    title: Text(chapter.title,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16)),
                    subtitle: Text(chapter.description,
                        style: const TextStyle(
                            fontSize: 13, color: Colors.black54)),
                    children: chapterVideos.isEmpty
                        ? [
                      const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text("No videos for this chapter."),
                      )
                    ]
                        : chapterVideos.map((video) {
                      return ListTile(
                        leading: SizedBox(
                          width:90,
                          child: ClipRRect(
                            borderRadius: const BorderRadius.all( Radius.circular(10)),
                            child: Image.network(
                              getYoutubeThumbnail(video.videoUrl),
                              height: 90,
                              width: double.infinity,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) => Container(
                                width: double.infinity,
                                height: 90,
                                color: Colors.grey[300],
                                child: const Icon(Icons.broken_image),
                              ),
                            ),
                          ),
                        ),
                        title: Text(video.title,maxLines: 1,),
                        subtitle: Text(video.description,maxLines: 1,),
                        trailing: video.isPaid
                            ? const Icon(Icons.lock_outline_rounded, color: Colors.red)
                            : const Icon(Icons.lock, color: Colors.green),
                      );
                    }).toList(),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
