import 'package:equatable/equatable.dart';

/// Educational article entity
class Article extends Equatable {
  final String id;
  final String title;
  final String summary;
  final String content;
  final String? imageUrl;
  final String category;
  final int readTimeMinutes;
  final DateTime publishedAt;
  final List<String> tags;
  final int viewCount;

  const Article({
    required this.id,
    required this.title,
    required this.summary,
    required this.content,
    this.imageUrl,
    required this.category,
    required this.readTimeMinutes,
    required this.publishedAt,
    required this.tags,
    required this.viewCount,
  });

  /// Get formatted read time
  String get readTimeText => '$readTimeMinutes min read';

  /// Check if article is new (published within 7 days)
  bool get isNew {
    final now = DateTime.now();
    return now.difference(publishedAt).inDays <= 7;
  }

  @override
  List<Object?> get props => [
    id,
    title,
    summary,
    content,
    imageUrl,
    category,
    readTimeMinutes,
    publishedAt,
    tags,
    viewCount,
  ];
}

/// Education category for filtering
class EducationCategory extends Equatable {
  final String id;
  final String name;
  final String? iconName;
  final String color;
  final int articleCount;

  const EducationCategory({
    required this.id,
    required this.name,
    this.iconName,
    required this.color,
    required this.articleCount,
  });

  @override
  List<Object?> get props => [id, name, iconName, color, articleCount];
}
