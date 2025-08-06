import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import '../../models/video_model.dart';
import '../commons/colors.dart';

class YoutubePlayerPage extends StatefulWidget {
  final Video selectedVideo;
  final List<Video> allVideosInChapter;

  const YoutubePlayerPage({
    super.key,
    required this.selectedVideo,
    required this.allVideosInChapter,
  });

  @override
  State<YoutubePlayerPage> createState() => _YoutubePlayerPageState();
}

class _YoutubePlayerPageState extends State<YoutubePlayerPage> {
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
                      const Chip(label: Text("Paid",style: TextStyle(color: Colors.white),), backgroundColor: Colors.redAccent)
                    else
                      const Chip(label: Text("Free",style: TextStyle(color: Colors.white)), backgroundColor: Colors.green),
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
                        builder: (_) => YoutubePlayerPage(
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




class VideoPage extends StatefulWidget {
  final String title;
  final String videoUrl;

  const VideoPage({super.key, required this.title, required this.videoUrl});

  @override
  State<VideoPage> createState() => _VideoPageState();
}

class _VideoPageState extends State<VideoPage> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.network(widget.videoUrl)
      ..initialize().then((_) => setState(() {}))
      ..play();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: _controller.value.isInitialized
          ? SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Video with overlayed play/pause button
            Stack(
              alignment: Alignment.center,
              children: [
                AspectRatio(
                  aspectRatio: _controller.value.aspectRatio,
                  child: VideoPlayer(_controller),
                ),
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _controller.value.isPlaying
                          ? _controller.pause()
                          : _controller.play();
                    });
                  },
                  child: CircleAvatar(
                    radius: 28,
                    backgroundColor: Colors.black45,
                    child: Icon(
                      _controller.value.isPlaying ? Icons.pause : Icons.play_arrow,
                      color: Colors.white,
                      size: 32,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Title
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                widget.title,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
            ),

            const SizedBox(height: 8),

            // Description
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'This is a brief description of the video lesson. It can include what learners will gain or key takeaways.',
                style: TextStyle(
                  fontSize: 16,
                  color: isDark ? Colors.white70 : Colors.black54,
                ),
              ),
            ),

            const SizedBox(height: 24),
          ],
        ),
      )
          : const Center(child: CircularProgressIndicator()),
    );
  }
}