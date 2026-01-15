import 'package:equatable/equatable.dart';

/// Reward entity representing a redeemable reward
/// All rewards are read-only and managed by admin system
class Reward extends Equatable {
  final String id;
  final String title;
  final String description;
  final int requiredPoints;
  final String? imageUrl;
  final bool isAvailable;
  final int stockCount;
  final String redemptionInstructions;
  final String category;
  final DateTime? expiresAt;

  const Reward({
    required this.id,
    required this.title,
    required this.description,
    required this.requiredPoints,
    this.imageUrl,
    required this.isAvailable,
    required this.stockCount,
    required this.redemptionInstructions,
    required this.category,
    this.expiresAt,
  });

  /// Check if reward is in stock
  bool get isInStock => stockCount > 0;

  /// Check if reward is actually available for viewing
  bool get canView => isAvailable;

  /// Check if reward has expired
  bool get isExpired {
    if (expiresAt == null) return false;
    return DateTime.now().isAfter(expiresAt!);
  }

  /// Get availability status text
  String get availabilityText {
    if (!isAvailable) return 'Unavailable';
    if (!isInStock) return 'Out of Stock';
    if (stockCount < 10) return 'Limited: $stockCount left';
    return 'Available';
  }

  @override
  List<Object?> get props => [
    id,
    title,
    description,
    requiredPoints,
    imageUrl,
    isAvailable,
    stockCount,
    redemptionInstructions,
    category,
    expiresAt,
  ];
}

/// Reward category for filtering
class RewardCategory extends Equatable {
  final String id;
  final String name;
  final String? iconName;
  final int rewardCount;

  const RewardCategory({
    required this.id,
    required this.name,
    this.iconName,
    required this.rewardCount,
  });

  @override
  List<Object?> get props => [id, name, iconName, rewardCount];
}
