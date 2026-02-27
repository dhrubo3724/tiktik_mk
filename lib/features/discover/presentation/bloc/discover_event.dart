import 'package:equatable/equatable.dart';

abstract class DiscoverEvent extends Equatable {
  const DiscoverEvent();
  @override
  List<Object?> get props => [];
}

class LoadDiscoverEvent extends DiscoverEvent {
  const LoadDiscoverEvent();
}

class SearchEvent extends DiscoverEvent {
  final String query;
  const SearchEvent(this.query);
  @override
  List<Object?> get props => [query];
}

class ClearSearchEvent extends DiscoverEvent {
  const ClearSearchEvent();
}

class SelectHashtagEvent extends DiscoverEvent {
  final String hashtag;
  const SelectHashtagEvent(this.hashtag);
  @override
  List<Object?> get props => [hashtag];
}
