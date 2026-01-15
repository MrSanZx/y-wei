import 'package:equatable/equatable.dart';

/// Badge entity for user achievements
class Badge extends Equatable {
  final String id;
  final String name;
  final String description;
  final String iconUrl;
  final BadgeRarity rarity;
  final bool isEarned;
  final DateTime? earnedAt;
  final int requiredPoints;
  final String category;

  const Badge({
    required this.id,
    required this.name,
    required this.description,
    required this.iconUrl,
    required this.rarity,
    required this.isEarned,
    this.earnedAt,
    required this.requiredPoints,
    required this.category,
  });

  /// Get rarity color
  String get rarityColor {
    switch (rarity) {
      case BadgeRarity.common:
        return '#9E9E9E';
      case BadgeRarity.uncommon:
        return '#4CAF50';
      case BadgeRarity.rare:
        return '#2196F3';
      case BadgeRarity.epic:
        return '#9C27B0';
      case BadgeRarity.legendary:
        return '#FFD700';
    }
  }

  @override
  List<Object?> get props => [
    id,
    name,
    description,
    iconUrl,
    rarity,
    isEarned,
    earnedAt,
    requiredPoints,
    category,
  ];
}

/// Badge rarity levels
enum BadgeRarity {
  common,
  uncommon,
  rare,
  epic,
  legendary;

  String get displayName {
    switch (this) {
      case BadgeRarity.common:
        return 'Common';
      case BadgeRarity.uncommon:
        return 'Uncommon';
      case BadgeRarity.rare:
        return 'Rare';
      case BadgeRarity.epic:
        return 'Epic';
      case BadgeRarity.legendary:
        return 'Legendary';
    }
  }

  static BadgeRarity fromString(String value) {
    switch (value.toLowerCase()) {
      case 'common':
        return BadgeRarity.common;
      case 'uncommon':
        return BadgeRarity.uncommon;
      case 'rare':
        return BadgeRarity.rare;
      case 'epic':
        return BadgeRarity.epic;
      case 'legendary':
        return BadgeRarity.legendary;
      default:
        return BadgeRarity.common;
    }
  }
}
