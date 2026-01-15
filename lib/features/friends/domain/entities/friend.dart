import 'package:equatable/equatable.dart';

/// Friend entity for social features
class Friend extends Equatable {
  final String id;
  final String name;
  final String? avatarUrl;
  final int totalPoints;
  final int rank;
  final DateTime addedAt;
  final bool isOnline;

  const Friend({
    required this.id,
    required this.name,
    this.avatarUrl,
    required this.totalPoints,
    required this.rank,
    required this.addedAt,
    required this.isOnline,
  });

  /// Get user initials for avatar placeholder
  String get initials {
    final parts = name.split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.isNotEmpty ? name[0].toUpperCase() : 'U';
  }

  /// Get rank display string
  String get rankDisplay {
    if (rank == 1) return '🥇';
    if (rank == 2) return '🥈';
    if (rank == 3) return '🥉';
    return '#$rank';
  }

  @override
  List<Object?> get props => [
    id,
    name,
    avatarUrl,
    totalPoints,
    rank,
    addedAt,
    isOnline,
  ];
}

/// Leaderboard entry for rankings
class LeaderboardEntry extends Equatable {
  final int rank;
  final String id;
  final String name;
  final String? avatarUrl;
  final int totalPoints;
  final int weeklyPoints;
  final bool isCurrentUser;
  final bool isFriend;

  const LeaderboardEntry({
    required this.rank,
    required this.id,
    required this.name,
    this.avatarUrl,
    required this.totalPoints,
    required this.weeklyPoints,
    required this.isCurrentUser,
    required this.isFriend,
  });

  /// Get rank display with medal emoji for top 3
  String get rankDisplay {
    if (rank == 1) return '🥇';
    if (rank == 2) return '🥈';
    if (rank == 3) return '🥉';
    return '$rank';
  }

  /// Get initials for avatar placeholder
  String get initials {
    final parts = name.split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.isNotEmpty ? name[0].toUpperCase() : 'U';
  }

  @override
  List<Object?> get props => [
    rank,
    id,
    name,
    avatarUrl,
    totalPoints,
    weeklyPoints,
    isCurrentUser,
    isFriend,
  ];
}
