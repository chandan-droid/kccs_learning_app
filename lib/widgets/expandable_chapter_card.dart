import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../models/chapter_model.dart';
import '../models/video_model.dart';

class ExpandableChapterCard extends StatefulWidget {
  final Chapter chapter;
  final List<Video> videos;

  const ExpandableChapterCard({
    super.key,
    required this.chapter,
    required this.videos,
  });

  @override
  State<ExpandableChapterCard> createState() => _ExpandableChapterCardState();
}

class _ExpandableChapterCardState extends State<ExpandableChapterCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      width: _expanded ? 300 : 200,
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Chapter header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(widget.chapter.title, style: const TextStyle(fontWeight: FontWeight.bold)),
              IconButton(
                icon: Icon(_expanded ? Icons.expand_less : Icons.expand_more),
                onPressed: () => setState(() => _expanded = !_expanded),
              ),
            ],
          ),
          Text(widget.chapter.description, maxLines: 2, overflow: TextOverflow.ellipsis),

          // Videos (if expanded)
          if (_expanded)
            const SizedBox(height: 10),
          if (_expanded)
            ...widget.videos.map((video) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  const Icon(Icons.play_arrow, color: Colors.green),
                  const SizedBox(width: 8),
                  Expanded(child: Text(video.title, overflow: TextOverflow.ellipsis)),
                ],
              ),
            )),
        ],
      ),
    );
  }
}
