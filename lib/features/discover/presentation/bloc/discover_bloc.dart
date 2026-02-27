import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/mock_data_source.dart';
import 'discover_event.dart';
import 'discover_state.dart';

class DiscoverBloc extends Bloc<DiscoverEvent, DiscoverState> {
  final MockDataSource _dataSource;

  DiscoverBloc({MockDataSource? dataSource})
    : _dataSource = dataSource ?? MockDataSource(),
      super(const DiscoverState()) {
    on<LoadDiscoverEvent>(_onLoadDiscover);
    on<SearchEvent>(_onSearch);
    on<ClearSearchEvent>(_onClearSearch);
    on<SelectHashtagEvent>(_onSelectHashtag);
  }

  Future<void> _onLoadDiscover(
    LoadDiscoverEvent event,
    Emitter<DiscoverState> emit,
  ) async {
    emit(state.copyWith(status: DiscoverStatus.loading));
    await Future.delayed(const Duration(milliseconds: 600));
    final videos = _dataSource.videos;
    final hashtags = _dataSource.getTrendingHashtags();
    emit(
      state.copyWith(
        status: DiscoverStatus.success,
        trendingVideos: videos,
        trendingHashtags: hashtags,
      ),
    );
  }

  Future<void> _onSearch(SearchEvent event, Emitter<DiscoverState> emit) async {
    final query = event.query.trim();
    emit(state.copyWith(searchQuery: query, isSearching: query.isNotEmpty));
    if (query.isEmpty) {
      emit(state.copyWith(searchVideoResults: [], searchUserResults: []));
      return;
    }
    await Future.delayed(const Duration(milliseconds: 400));
    final videoResults = _dataSource.searchVideos(query);
    final userResults = _dataSource.searchUsers(query);
    emit(
      state.copyWith(
        searchVideoResults: videoResults,
        searchUserResults: userResults,
      ),
    );
  }

  void _onClearSearch(ClearSearchEvent event, Emitter<DiscoverState> emit) {
    emit(
      state.copyWith(
        searchQuery: '',
        isSearching: false,
        searchVideoResults: [],
        searchUserResults: [],
      ),
    );
  }

  void _onSelectHashtag(SelectHashtagEvent event, Emitter<DiscoverState> emit) {
    add(SearchEvent(event.hashtag.replaceFirst('#', '')));
  }
}
