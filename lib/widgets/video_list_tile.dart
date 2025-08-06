import 'package:flutter/material.dart';
import '../models/video_model.dart';
import '../utils/yt_thumbnail.dart';

class VideoListTile extends StatelessWidget {
  final Video video;
  final VoidCallback? onTap;

  const VideoListTile({
    Key? key,
    required this.video,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      leading: SizedBox(
        width: 90,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.network(
            getYoutubeThumbnail(video.videoUrl),
            height: 90,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              height: 90,
              color: Colors.grey[300],
              child: const Icon(Icons.broken_image),
            ),
          ),
        ),
      ),
      title: Text(video.title, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Text(video.description, maxLines: 1, overflow: TextOverflow.ellipsis),
      trailing: Icon(
        video.isPaid ? Icons.lock_outline_rounded : Icons.lock_open,
        color: video.isPaid ? Colors.red : Colors.green,
      ),
    );
  }
}
