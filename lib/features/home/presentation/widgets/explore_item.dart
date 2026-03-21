/// A data model representing an item in the explore screen.
class ExploreItem {
  const ExploreItem({
    required this.title,
    required this.meta,
    required this.topic,
    required this.tab,
    required this.imageSeed,
    this.isLive = false,
  });

  final String title;
  final String meta;
  final String topic;
  final String tab;
  final String imageSeed;
  final bool isLive;
}
