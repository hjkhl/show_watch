import '../features/suggestion/suggestion_service.dart';
import '../features/watchlist/watchlist_service.dart';

class AppData {
  static late SuggestionService suggestionService;
  static late WatchlistService watchlistService;

  static void init() {
    suggestionService = SuggestionService();
    watchlistService = WatchlistService();
  }
}
