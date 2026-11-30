import 'package:material_ui/material_ui.dart';
import 'sliver_appbar.dart';
import '../view_video_page/elevated_card.dart';
import '../view_video_page/view_video_page.dart';

class YouTubeFeedPage extends StatefulWidget {
  @override
  _YouTubeFeedPageState createState() => _YouTubeFeedPageState();
}

class _YouTubeFeedPageState extends State<YouTubeFeedPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: <Widget>[
            SliverPersistentHeader(
              delegate: SliverAppBarDelegate(),
              floating: true,
            ),
            SliverList(
              delegate: SliverChildListDelegate([
                VideoTile(),
                VideoTile(),
                VideoTile(),
                VideoTile(),
                VideoTile(),
                VideoTile(),
              ]),
            ),
          ],
        ),
      ),
    );
  }
}

class VideoTile extends StatefulWidget {
  @override
  _VideoTileState createState() => _VideoTileState();
}

class _VideoTileState extends State<VideoTile> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => ViewVideoPage()),
      ),
      child: ElevatedCard(
        Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[AspectRatio(aspectRatio: 16 / 9)],
        ),
        color: Colors.black,
      ),
    );
  }
}
