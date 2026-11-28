import 'package:material_ui/material_ui.dart';
import 'package:http/http.dart' as http;

import 'package:flutter_erp/apps/flutter_youtube_search/ui/home_page.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/model/network/youtube_data_source.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/model/repository/youtube_repository.dart';

void main() {
  runApp(const YoutubeSearchApp());
}

class YoutubeSearchApp extends StatefulWidget {
  const YoutubeSearchApp({super.key});

  @override
  State<YoutubeSearchApp> createState() => _YoutubeSearchAppState();
}

class _YoutubeSearchAppState extends State<YoutubeSearchApp> {
  late final http.Client _client;
  late final YoutubeRepository _repository;

  @override
  void initState() {
    super.initState();
    _client = http.Client();
    _repository = YoutubeRepository(YoutubeDataSource(_client));
  }

  @override
  void dispose() {
    _client.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'YouTube Search',
      home: HomePage(repository: _repository),
    );
  }
}
