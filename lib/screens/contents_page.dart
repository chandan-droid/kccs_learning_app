import 'package:flutter/material.dart';
import 'package:kccs_learning_app/screens/video_page.dart';

import 'doc_viewer_page.dart';


class CategoryContentPage extends StatelessWidget {
  final String level;
  final String category;

  const CategoryContentPage({
    super.key,
    required this.level,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    // Simulated content
    final List<Map<String, String>> contentItems = [
      {"title": "Introduction to JLPT", "type": "document", "url": "https://res.cloudinary.com/df43ypj7r/image/upload/v1753175779/guidebook_s_e_uxkg75.pdf"},
      {"title": "Hiragana Basics", "type": "video", "url": "https://res.cloudinary.com/df43ypj7r/video/upload/v1753175541/Hiragana_Quiz_for_Beginners_Learn_Japanese_-_Mirko_720p_h264_kntz0i.mp4"},
      {"title": "Katakana Worksheet", "type": "document", "url": "https://res.cloudinary.com/df43ypj7r/image/upload/v1753175779/guidebook_s_e_uxkg75.pdf"},
      {"title": "Grammar Lesson 1", "type": "video", "url": "https://res.cloudinary.com/df43ypj7r/video/upload/v1753175541/Hiragana_Quiz_for_Beginners_Learn_Japanese_-_Mirko_720p_h264_kntz0i.mp4"},
      {"title": "Vocabulary List", "type": "document", "url": "https://res.cloudinary.com/df43ypj7r/image/upload/v1753175779/guidebook_s_e_uxkg75.pdf"},
      {"title": "JLPT Practice Video", "type": "video", "url": "https://res.cloudinary.com/df43ypj7r/video/upload/v1753175541/Hiragana_Quiz_for_Beginners_Learn_Japanese_-_Mirko_720p_h264_kntz0i.mp4"},
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text('$category - $level'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: contentItems.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final item = contentItems[index];
          final isVideo = item['type'] == 'video';
          final title = item['title']!;
          final url = item['url']!;

          return Card(
            elevation: 4,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: isVideo ? Colors.redAccent : Colors.indigo,
                child: Icon(
                  isVideo ? Icons.play_arrow : Icons.description,
                  color: Colors.white,
                ),
              ),
              title: Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 18),
              onTap: () {
                if (isVideo) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => VideoPage(title: title, videoUrl: url),
                    ),
                  );
                } else {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DocumentViewerPage(title: title, pdfAssetPath: url),
                    ),
                  );
                }
              },
            ),
          );
        },
      ),
    );
  }
}
