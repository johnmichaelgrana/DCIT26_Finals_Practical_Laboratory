// Lab 6: immutable structured data, independent of Flutter widgets.
class CampusResource {
  const CampusResource({
    required this.id,
    required this.title,
    required this.description,
    required this.rating,
  })  : assert(id != ''),
        assert(title != ''),
        assert(description != ''),
        assert(rating >= 0 && rating <= 5);

  final String id;
  final String title;
  final String description;
  final double rating;
}
