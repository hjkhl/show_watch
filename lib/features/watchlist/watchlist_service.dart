import '../models/show_model.dart';

class WatchlistService {
  final List<ShowModel> _watchlist = [];

  List<ShowModel> get watchlist => _watchlist;

  void add(ShowModel show) {
    _watchlist.add(show);
  }

  void update(ShowModel show) {
    // already updated by reference
  }
}
