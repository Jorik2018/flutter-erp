import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'package:flutter_erp/apps/flutter_youtube_search/bloc/details/bloc.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/model/details/details_model.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/model/repository/youtube_repository.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/ui/center_message.dart';

class DetailsPage extends StatefulWidget {
  final String videoId;
  final YoutubeRepository repository;

  const DetailsPage({
    super.key,
    required this.videoId,
    required this.repository,
  });

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  late final DetailsBloc _detailsBloc;

  @override
  void initState() {
    super.initState();
    _detailsBloc = DetailsBloc(widget.repository)
      ..onFetchVideoDetails(id: widget.videoId);
  }

  @override
  void dispose() {
    _detailsBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<DetailsBloc>.value(
      value: _detailsBloc,
      child: Scaffold(
        body: BlocBuilder<DetailsBloc, DetailsState>(
          builder: _buildBlocBuilder,
        ),
      ),
    );
  }

  Widget _buildBlocBuilder(BuildContext context, DetailsState state) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          expandedHeight: 280,
          pinned: true,
          flexibleSpace: _buildFlexibleSpaceBar(state),
        ),
        _buildBody(state),
      ],
    );
  }

  FlexibleSpaceBar _buildFlexibleSpaceBar(DetailsState state) {
    if (state.isLoading) {
      return const FlexibleSpaceBar();
    }

    if (!state.isSuccess) {
      return FlexibleSpaceBar(
        background: CenterMessage(
          iconData: Icons.error_outline,
          message: state.error,
        ),
      );
    }

    final video = state.videoItems!;
    return FlexibleSpaceBar(
      title: Text(
        video.snippet.title,
        style: const TextStyle(color: Colors.white),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      background: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            video.snippet.thumbnails.high.url,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) =>
                const Center(child: Icon(Icons.broken_image_outlined)),
          ),
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                stops: [0.15, 0.5],
                colors: [Colors.black87, Colors.transparent],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody(DetailsState state) {
    if (state.isLoading) {
      return const SliverFillRemaining(
        child: Center(child: CircularProgressIndicator()),
      );
    }

    if (!state.isSuccess) {
      return SliverFillRemaining(
        child: CenterMessage(
          message: state.error,
          iconData: Icons.error_outline,
        ),
      );
    }

    return _buildRemainingDetailsList(state.videoItems!.snippet);
  }

  Widget _buildRemainingDetailsList(VideoSnippet snippet) {
    return SliverPadding(
      padding: const EdgeInsets.all(8),
      sliver: SliverList(
        delegate: SliverChildListDelegate([
          const SizedBox(height: 5),
          Text(
            snippet.title,
            style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 5),
          if (snippet.tags.isNotEmpty)
            Wrap(
              spacing: 10,
              children: snippet.tags
                  .map((tag) => Chip(label: Text(tag)))
                  .toList(),
            ),
          const SizedBox(height: 5),
          Text('Description', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 5),
          Text(snippet.description),
        ]),
      ),
    );
  }
}
