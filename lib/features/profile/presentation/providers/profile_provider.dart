import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/badge.dart';

/// Profile state for managing user profile data
class ProfileState {
  final List<Badge> badges;
  final bool isLoading;
  final String? error;

  const ProfileState({
    this.badges = const [],
    this.isLoading = false,
    this.error,
  });

  ProfileState copyWith({List<Badge>? badges, bool? isLoading, String? error}) {
    return ProfileState(
      badges: badges ?? this.badges,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }

  List<Badge> get earnedBadges => badges.where((b) => b.isEarned).toList();
  List<Badge> get lockedBadges => badges.where((b) => !b.isEarned).toList();
}

/// Profile notifier for managing profile data
class ProfileNotifier extends StateNotifier<ProfileState> {
  ProfileNotifier() : super(const ProfileState()) {
    loadProfile();
  }

  Future<void> loadProfile() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      await Future.delayed(const Duration(milliseconds: 500));

      final badges = [
        Badge(
          id: '1',
          name: 'First Steps',
          description: 'Earned your first 100 points',
          iconUrl: '',
          rarity: BadgeRarity.common,
          isEarned: true,
          earnedAt: DateTime.now().subtract(const Duration(days: 30)),
          requiredPoints: 100,
          category: 'milestone',
        ),
        Badge(
          id: '2',
          name: 'Recycling Hero',
          description: 'Recycled 50 items',
          iconUrl: '',
          rarity: BadgeRarity.uncommon,
          isEarned: true,
          earnedAt: DateTime.now().subtract(const Duration(days: 15)),
          requiredPoints: 500,
          category: 'recycling',
        ),
        Badge(
          id: '3',
          name: 'Knowledge Seeker',
          description: 'Completed 5 educational quizzes',
          iconUrl: '',
          rarity: BadgeRarity.uncommon,
          isEarned: true,
          earnedAt: DateTime.now().subtract(const Duration(days: 7)),
          requiredPoints: 300,
          category: 'education',
        ),
        const Badge(
          id: '4',
          name: 'Eco Champion',
          description: 'Reach 5000 total points',
          iconUrl: '',
          rarity: BadgeRarity.rare,
          isEarned: false,
          requiredPoints: 5000,
          category: 'milestone',
        ),
        const Badge(
          id: '5',
          name: 'Social Butterfly',
          description: 'Add 10 friends',
          iconUrl: '',
          rarity: BadgeRarity.rare,
          isEarned: false,
          requiredPoints: 0,
          category: 'social',
        ),
        const Badge(
          id: '6',
          name: 'Planet Guardian',
          description: 'Plant 10 trees through rewards',
          iconUrl: '',
          rarity: BadgeRarity.epic,
          isEarned: false,
          requiredPoints: 7500,
          category: 'rewards',
        ),
        const Badge(
          id: '7',
          name: 'Legend',
          description: 'Reach #1 on the leaderboard',
          iconUrl: '',
          rarity: BadgeRarity.legendary,
          isEarned: false,
          requiredPoints: 0,
          category: 'achievement',
        ),
      ];

      state = state.copyWith(badges: badges, isLoading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, error: 'Failed to load profile');
    }
  }

  Future<void> refresh() async {
    await loadProfile();
  }
}

final profileProvider = StateNotifierProvider<ProfileNotifier, ProfileState>((
  ref,
) {
  return ProfileNotifier();
});
