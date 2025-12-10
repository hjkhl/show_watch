class ShowModel {
  final String title;
  final String genre;
  final String image;
  String status; // watched, watching, want_to_watch
  double rating;
  String review;

  ShowModel({
    required this.title,
    required this.genre,
    required this.image,
    this.status = "want_to_watch",
    this.rating = 0,
    this.review = "",
  });
}
