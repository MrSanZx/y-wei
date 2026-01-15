import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/reward.dart';

/// Rewards state for managing rewards list
class RewardsState {
  final List<Reward> rewards;
  final List<RewardCategory> categories;
  final String? selectedCategory;
  final bool isLoading;
  final String? error;

  const RewardsState({
    this.rewards = const [],
    this.categories = const [],
    this.selectedCategory,
    this.isLoading = false,
    this.error,
  });

  RewardsState copyWith({
    List<Reward>? rewards,
    List<RewardCategory>? categories,
    String? selectedCategory,
    bool? isLoading,
    String? error,
  }) {
    return RewardsState(
      rewards: rewards ?? this.rewards,
      categories: categories ?? this.categories,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }

  /// Get filtered rewards by category
  List<Reward> get filteredRewards {
    if (selectedCategory == null || selectedCategory == 'all') {
      return rewards;
    }
    return rewards.where((r) => r.category == selectedCategory).toList();
  }
}

/// Rewards notifier for managing rewards data
class RewardsNotifier extends StateNotifier<RewardsState> {
  RewardsNotifier() : super(const RewardsState()) {
    loadRewards();
  }

  /// Load rewards data (read-only from API)
  Future<void> loadRewards() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      await Future.delayed(const Duration(seconds: 1));

      // Mock categories
      final categories = [
        const RewardCategory(
          id: 'all',
          name: 'All',
          iconName: 'category',
          rewardCount: 8,
        ),
        const RewardCategory(
          id: 'vouchers',
          name: 'Vouchers',
          iconName: 'card_giftcard',
          rewardCount: 3,
        ),
        const RewardCategory(
          id: 'merchandise',
          name: 'Merchandise',
          iconName: 'shopping_bag',
          rewardCount: 3,
        ),
        const RewardCategory(
          id: 'donations',
          name: 'Donations',
          iconName: 'volunteer_activism',
          rewardCount: 2,
        ),
      ];

      // Mock rewards data (read-only)
      final rewards = [
        const Reward(
          id: '1',
          title: 'Coffee Shop Voucher',
          description: 'Get a free coffee at participating eco-friendly cafes',
          requiredPoints: 500,
          imageUrl: null,
          isAvailable: true,
          stockCount: 25,
          redemptionInstructions:
              '1. Show this voucher at the counter\n2. Mention EcoPoints app\n3. Enjoy your free coffee!',
          category: 'vouchers',
        ),
        const Reward(
          id: '2',
          title: 'Reusable Water Bottle',
          description:
              'Premium stainless steel water bottle with EcoPoints branding',
          requiredPoints: 1000,
          imageUrl: null,
          isAvailable: true,
          stockCount: 50,
          redemptionInstructions:
              '1. Visit the nearest EcoPoints partner store\n2. Show your redemption code\n3. Collect your bottle',
          category: 'merchandise',
        ),
        const Reward(
          id: '3',
          title: 'Plant a Tree',
          description:
              'We will plant a tree in your name at a local conservation area',
          requiredPoints: 750,
          imageUrl: null,
          isAvailable: true,
          stockCount: 100,
          redemptionInstructions:
              '1. Select your preferred location\n2. Confirm your participation\n3. Receive a certificate with GPS coordinates',
          category: 'donations',
        ),
        const Reward(
          id: '4',
          title: 'Eco Tote Bag',
          description: 'Canvas tote bag made from recycled materials',
          requiredPoints: 300,
          imageUrl: null,
          isAvailable: true,
          stockCount: 75,
          redemptionInstructions:
              '1. Visit any partner location\n2. Show your redemption code\n3. Pick your preferred color',
          category: 'merchandise',
        ),
        const Reward(
          id: '5',
          title: 'Restaurant Discount',
          description: '20% off at eco-certified restaurants',
          requiredPoints: 400,
          imageUrl: null,
          isAvailable: true,
          stockCount: 15,
          redemptionInstructions:
              '1. Show this voucher when ordering\n2. Valid for dine-in only\n3. Cannot be combined with other offers',
          category: 'vouchers',
        ),
        const Reward(
          id: '6',
          title: 'Wildlife Donation',
          description: 'Donate to local wildlife conservation efforts',
          requiredPoints: 500,
          imageUrl: null,
          isAvailable: true,
          stockCount: 999,
          redemptionInstructions:
              '1. Choose your preferred wildlife cause\n2. Confirm donation\n3. Receive thank you certificate',
          category: 'donations',
        ),
        const Reward(
          id: '7',
          title: 'Eco Starter Kit',
          description: 'Bamboo utensils, metal straw, and cloth napkin set',
          requiredPoints: 800,
          imageUrl: null,
          isAvailable: false,
          stockCount: 0,
          redemptionInstructions: 'Currently unavailable. Check back soon!',
          category: 'merchandise',
        ),
        const Reward(
          id: '8',
          title: 'Movie Tickets',
          description: 'Two movie tickets at partner cinemas',
          requiredPoints: 600,
          imageUrl: null,
          isAvailable: true,
          stockCount: 8,
          redemptionInstructions:
              '1. Show redemption code at box office\n2. Valid for any movie\n3. Includes small popcorn',
          category: 'vouchers',
        ),
      ];

      state = state.copyWith(
        rewards: rewards,
        categories: categories,
        selectedCategory: 'all',
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to load rewards. Please try again.',
      );
    }
  }

  /// Select category filter
  void selectCategory(String categoryId) {
    state = state.copyWith(selectedCategory: categoryId);
  }

  /// Refresh rewards
  Future<void> refresh() async {
    await loadRewards();
  }
}

/// Provider for rewards state
final rewardsProvider = StateNotifierProvider<RewardsNotifier, RewardsState>((
  ref,
) {
  return RewardsNotifier();
});

/// Provider for available rewards only
final availableRewardsProvider = Provider<List<Reward>>((ref) {
  final state = ref.watch(rewardsProvider);
  return state.filteredRewards.where((r) => r.isAvailable).toList();
});
