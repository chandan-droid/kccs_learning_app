import 'package:flutter/material.dart';
import 'package:kccs_learning_app/providers/search_query_provider.dart';
import 'package:kccs_learning_app/screens/video_page.dart';
import 'package:provider/provider.dart';
import '../../widgets/free_video_tile.dart';
import '../utils/yt_thumbnail.dart';
import '../widgets/video_list_tile.dart';

class VideoSearchResultsPage extends StatelessWidget {
  final String query;
  const VideoSearchResultsPage({super.key, required this.query});

  @override
  Widget build(BuildContext context) {
    final videoSearchProvider = Provider.of<SearchQueryProvider>(context);
    videoSearchProvider.search(query);
    final results = videoSearchProvider.filteredVideos;

    return Scaffold(
      appBar: AppBar(
        title: Text("Search: $query"),
      ),
      body: results.isEmpty
          ? const Center(child: Text("No results found."))
          : ListView.builder(
        itemCount: results.length,
        itemBuilder: (_, index) {
          final video = results[index];
          return VideoListTile(
            video: results[index],
            onTap: (){
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => YoutubePlayerPage(selectedVideo: video, allVideosInChapter: results,)
                ),
              );
            },
          );
        },
      ),
    );
  }
}
