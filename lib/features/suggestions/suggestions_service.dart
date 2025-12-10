class SuggestionService {
  final Map<String, List<String>> suggestions = {
    "Action": ["Extraction", "John Wick", "Mad Max"],
    "Comedy": ["Brooklyn 99", "The Office", "Superbad"],
    "Drama": ["Breaking Bad", "Peaky Blinders", "The Crown"],
    "Romance": ["La La Land", "The Notebook", "About Time"],
  };

  List<String> getSuggestions(List<String> genres) {
    List<String> results = [];

    for (var g in genres) {
      if (suggestions.containsKey(g)) {
        results.addAll(suggestions[g]!);
      }
    }
    return results.toSet().toList();
  }
}
