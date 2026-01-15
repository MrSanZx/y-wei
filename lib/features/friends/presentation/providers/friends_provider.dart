import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/friend.dart';

/// Friends state for managing friends and leaderboard
class FriendsState {
  final List<Friend> friends;
  final List<LeaderboardEntry> leaderboard;
  final bool isLoading;
  final String? error;
  final String? qrCode;

  const FriendsState({
    this.friends = const [],
    this.leaderboard = const [],
    this.isLoading = false,
    this.error,
    this.qrCode,
  });

  FriendsState copyWith({
    List<Friend>? friends,
    List<LeaderboardEntry>? leaderboard,
    bool? isLoading,
    String? error,
    String? qrCode,
  }) {
    return FriendsState(
      friends: friends ?? this.friends,
      leaderboard: leaderboard ?? this.leaderboard,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      qrCode: qrCode ?? this.qrCode,
    );
  }
}

/// Friends notifier for managing friends data
class FriendsNotifier extends StateNotifier<FriendsState> {
  FriendsNotifier() : super(const FriendsState()) {
    loadData();
  }

  Future<void> loadData() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      await Future.delayed(const Duration(seconds: 1));

      final friends = [
        Friend(
          id: '1',
          name: 'Sarah Johnson',
          avatarUrl: null,
          totalPoints: 2350,
          rank: 3,
          addedAt: DateTime.now().subtract(const Duration(days: 30)),
          isOnline: true,
        ),
        Friend(
          id: '2',
          name: 'Mike Chen',
          avatarUrl: null,
          totalPoints: 1890,
          rank: 8,
          addedAt: DateTime.now().subtract(const Duration(days: 45)),
          isOnline: false,
        ),
        Friend(
          id: '3',
          name: 'Emma Wilson',
          avatarUrl: null,
          totalPoints: 1650,
          rank: 15,
          addedAt: DateTime.now().subtract(const Duration(days: 20)),
          isOnline: true,
        ),
        Friend(
          id: '4',
          name: 'Alex Kim',
          avatarUrl: null,
          totalPoints: 1420,
          rank: 22,
          addedAt: DateTime.now().subtract(const Duration(days: 60)),
          isOnline: false,
        ),
        Friend(
          id: '5',
          name: 'Lisa Park',
          avatarUrl: null,
          totalPoints: 980,
          rank: 35,
          addedAt: DateTime.now().subtract(const Duration(days: 10)),
          isOnline: true,
        ),
      ];

      final leaderboard = [
        const LeaderboardEntry(
          rank: 1,
          id: 'user1',
          name: 'Green Champion',
          totalPoints: 5420,
          weeklyPoints: 350,
          isCurrentUser: false,
          isFriend: false,
        ),
        const LeaderboardEntry(
          rank: 2,
          id: 'user2',
          name: 'Eco Warrior',
          totalPoints: 4890,
          weeklyPoints: 280,
          isCurrentUser: false,
          isFriend: false,
        ),
        const LeaderboardEntry(
          rank: 3,
          id: '1',
          name: 'Sarah Johnson',
          totalPoints: 2350,
          weeklyPoints: 210,
          isCurrentUser: false,
          isFriend: true,
        ),
        const LeaderboardEntry(
          rank: 4,
          id: 'user4',
          name: 'Planet Saver',
          totalPoints: 2100,
          weeklyPoints: 195,
          isCurrentUser: false,
          isFriend: false,
        ),
        const LeaderboardEntry(
          rank: 5,
          id: 'user5',
          name: 'Nature Lover',
          totalPoints: 1980,
          weeklyPoints: 180,
          isCurrentUser: false,
          isFriend: false,
        ),
        const LeaderboardEntry(
          rank: 8,
          id: '2',
          name: 'Mike Chen',
          totalPoints: 1890,
          weeklyPoints: 150,
          isCurrentUser: false,
          isFriend: true,
        ),
        const LeaderboardEntry(
          rank: 12,
          id: 'current',
          name: 'You',
          totalPoints: 1250,
          weeklyPoints: 120,
          isCurrentUser: true,
          isFriend: false,
        ),
        const LeaderboardEntry(
          rank: 15,
          id: '3',
          name: 'Emma Wilson',
          totalPoints: 1650,
          weeklyPoints: 140,
          isCurrentUser: false,
          isFriend: true,
        ),
      ];

      state = state.copyWith(
        friends: friends,
        leaderboard: leaderboard,
        isLoading: false,
        qrCode: 'ECOPOINTS_USER_12345',
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to load friends data',
      );
    }
  }

  Future<void> refresh() async {
    await loadData();
  }

  Future<bool> addFriend(String code) async {
    // In production, this would call the API
    await Future.delayed(const Duration(seconds: 1));
    return true;
  }
}

final friendsProvider = StateNotifierProvider<FriendsNotifier, FriendsState>((
  ref,
) {
  return FriendsNotifier();
});
