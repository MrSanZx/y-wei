import 'package:equatable/equatable.dart';

/// Points summary entity for the home dashboard
/// Represents read-only points data from the admin system
class PointsSummary extends Equatable {
  final int totalPoints;
  final int todayPoints;
  final int weeklyPoints;
  final int monthlyPoints;
  final int rank;
  final double weeklyProgress; // Percentage 0-100
  final List<DailyPoints> weeklyData;

  const PointsSummary({
    required this.totalPoints,
    required this.todayPoints,
    required this.weeklyPoints,
    required this.monthlyPoints,
    required this.rank,
    required this.weeklyProgress,
    required this.weeklyData,
  });

  /// Get rank display string
  String get rankDisplay {
    if (rank == 1) return '1st';
    if (rank == 2) return '2nd';
    if (rank == 3) return '3rd';
    return '${rank}th';
  }

  @override
  List<Object?> get props => [
    totalPoints,
    todayPoints,
    weeklyPoints,
    monthlyPoints,
    rank,
    weeklyProgress,
    weeklyData,
  ];
}

/// Daily points for chart visualization
class DailyPoints extends Equatable {
  final DateTime date;
  final int points;
  final String dayName;

  const DailyPoints({
    required this.date,
    required this.points,
    required this.dayName,
  });

  @override
  List<Object?> get props => [date, points, dayName];
}

/// Points transaction history entry
class PointsTransaction extends Equatable {
  final String id;
  final int points;
  final String description;
  final TransactionType type;
  final DateTime timestamp;
  final String? category;

  const PointsTransaction({
    required this.id,
    required this.points,
    required this.description,
    required this.type,
    required this.timestamp,
    this.category,
  });

  /// Check if points were earned
  bool get isEarned => type == TransactionType.earned;

  /// Check if points were spent
  bool get isSpent => type == TransactionType.spent;

  @override
  List<Object?> get props => [
    id,
    points,
    description,
    type,
    timestamp,
    category,
  ];
}

/// Transaction type enum
enum TransactionType {
  earned,
  spent;

  String get displayName {
    switch (this) {
      case TransactionType.earned:
        return 'Earned';
      case TransactionType.spent:
        return 'Spent';
    }
  }

  static TransactionType fromString(String value) {
    switch (value.toLowerCase()) {
      case 'earned':
        return TransactionType.earned;
      case 'spent':
        return TransactionType.spent;
      default:
        return TransactionType.earned;
    }
  }
}
