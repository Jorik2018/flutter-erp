import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'package:flutter_erp/apps/flutter_youtube_search/bloc/search/bloc.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/model/repository/youtube_repository.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/model/search/search_model.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/ui/center_message.dart';
import 'package:flutter_erp/apps/flutter_youtube_search/ui/details_page.dart';

class HomePage extends StatefulWidget {
  final YoutubeRepository repository;

  const HomePage({super.key, required this.repository});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();
  late final SearchBloc _searchBloc;

  @override
  void initState() {
    super.initState();
    _searchBloc = SearchBloc(widget.repository);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<SearchBloc>.value(
      value: _searchBloc,
      child: Scaffold(
        appBar: AppBar(
          title: SearchField(onSubmitted: _searchBloc.onSearchInitiated),
        ),
        body: BlocBuilder<SearchBloc, SearchState>(
          builder: (context, state) {
            if (state.isInitial) {
              return const CenterMessage(
                message: 'Search for videos',
                iconData: Icons.ondemand_video,
              );
            }
            if (state.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state.isSuccess) {
              return _buildResultList(state);
            }
            return CenterMessage(
              message: state.error,
              iconData: Icons.error_outline,
            );
          },
        ),
      ),
    );
  }

  Widget _buildResultList(SearchState state) {
    return NotificationListener<ScrollNotification>(
      onNotification: _handleScrollNotification,
      child: ListView.builder(
        controller: _scrollController,
        itemCount: _calculateListItemsCount(state),
        itemBuilder: (context, index) {
          if (index >= state.searchResult.length) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: CircularProgressIndicator(),
              ),
            );
          }
          return _buildVideoListItem(state.searchResult[index]);
        },
      ),
    );
  }

  Widget _buildVideoListItem(SearchItems item) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => DetailsPage(
              videoId: item.id.videoId,
              repository: widget.repository,
            ),
          ),
        );
      },
      child: Card(
        elevation: 2,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AspectRatio(
                aspectRatio: 5 / 3,
                child: Image.network(
                  item.snippet.thumbnails.high.url,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) =>
                      const Center(child: Icon(Icons.broken_image_outlined)),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                item.snippet.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                item.snippet.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }

  int _calculateListItemsCount(SearchState state) {
    return state.searchResult.length + (state.hasReachedEndOfResults ? 0 : 1);
  }

  bool _handleScrollNotification(ScrollNotification notification) {
    if (notification is ScrollEndNotification &&
        _scrollController.hasClients &&
        _scrollController.position.extentAfter == 0 &&
        !_searchBloc.state.isLoading &&
        !_searchBloc.state.hasReachedEndOfResults &&
        _searchBloc.state.searchResult.isNotEmpty) {
      _searchBloc.onFetchNextPageResult();
    }
    return false;
  }
}

class SearchField extends StatefulWidget {
  final ValueChanged<String> onSubmitted;

  const SearchField({super.key, required this.onSubmitted});

  @override
  State<SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends State<SearchField> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_selectSearchText);
  }

  @override
  void dispose() {
    _focusNode
      ..removeListener(_selectSearchText)
      ..dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _selectSearchText() {
    if (_focusNode.hasFocus) {
      _searchController.selection = TextSelection(
        baseOffset: 0,
        extentOffset: _searchController.text.length,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _searchController,
      focusNode: _focusNode,
      onSubmitted: widget.onSubmitted,
      decoration: const InputDecoration(
        hintText: 'Search videos',
        prefixIcon: Icon(Icons.search),
        border: InputBorder.none,
      ),
    );
  }
}
