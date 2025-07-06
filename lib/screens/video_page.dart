import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import '../../models/video_model.dart';

class VideoPlayerPage extends StatefulWidget {
  final Video selectedVideo;
  final List<Video> allVideosInChapter;

  const VideoPlayerPage({
    super.key,
    required this.selectedVideo,
    required this.allVideosInChapter,
  });

  @override
  State<VideoPlayerPage> createState() => _VideoPlayerPageState();
}

class _VideoPlayerPageState extends State<VideoPlayerPage> {
  late YoutubePlayerController _controller;

  @override
  void initState() {
    final videoId = YoutubePlayer.convertUrlToId(widget.selectedVideo.videoUrl) ?? '';
    _controller = YoutubePlayerController(
      initialVideoId: videoId,
      flags: const YoutubePlayerFlags(autoPlay: false),
    );
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final otherVideos = widget.allVideosInChapter
        .where((v) => v.videoId != widget.selectedVideo.videoId)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Video Player'),
        //backgroundColor: Colors.deepPurple,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          YoutubePlayer(
            controller: _controller,
            showVideoProgressIndicator: true,
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.selectedVideo.title,
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Text(widget.selectedVideo.description),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Text("Uploaded: ${widget.selectedVideo.uploadedAt.toLocal()}",
                        style: const TextStyle(fontSize: 12, color: Colors.grey)),
                    const Spacer(),
                    if (widget.selectedVideo.isPaid)
                      const Chip(label: Text("Paid"), backgroundColor: Colors.redAccent)
                    else
                      const Chip(label: Text("Free"), backgroundColor: Colors.green),
                  ],
                ),
              ],
            ),
          ),
          const Divider(),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Text("Other Videos", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.builder(
              itemCount: otherVideos.length,
              itemBuilder: (context, index) {
                final video = otherVideos[index];
                return ListTile(
                  leading: const Icon(Icons.play_circle_fill, color: Colors.blue),
                  title: Text(video.title),
                  subtitle: Text(video.description, maxLines: 1, overflow: TextOverflow.ellipsis),
                  trailing: video.isPaid
                      ? const Icon(Icons.lock, color: Colors.redAccent)
                      : const Icon(Icons.lock_open, color: Colors.green),
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => VideoPlayerPage(
                          selectedVideo: video,
                          allVideosInChapter: widget.allVideosInChapter,
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
