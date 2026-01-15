import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/points_summary.dart';

/// Home state containing dashboard data
class HomeState {
  final PointsSummary? pointsSummary;
  final List<PointsTransaction> recentTransactions;
  final bool isLoading;
  final String? error;

  const HomeState({
    this.pointsSummary,
    this.recentTransactions = const [],
    this.isLoading = false,
    this.error,
  });

  HomeState copyWith({
    PointsSummary? pointsSummary,
    List<PointsTransaction>? recentTransactions,
    bool? isLoading,
    String? error,
  }) {
    return HomeState(
      pointsSummary: pointsSummary ?? this.pointsSummary,
      recentTransactions: recentTransactions ?? this.recentTransactions,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

/// Home notifier for managing dashboard data
class HomeNotifier extends StateNotifier<HomeState> {
  HomeNotifier() : super(const HomeState()) {
    loadDashboard();
  }

  /// Load dashboard data
  Future<void> loadDashboard() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      await Future.delayed(const Duration(seconds: 1));

      // Mock data - In production, fetch from API (read-only)
      final weeklyData = [
        DailyPoints(
          date: DateTime.now().subtract(const Duration(days: 6)),
          points: 45,
          dayName: 'Mon',
        ),
        DailyPoints(
          date: DateTime.now().subtract(const Duration(days: 5)),
          points: 32,
          dayName: 'Tue',
        ),
        DailyPoints(
          date: DateTime.now().subtract(const Duration(days: 4)),
          points: 58,
          dayName: 'Wed',
        ),
        DailyPoints(
          date: DateTime.now().subtract(const Duration(days: 3)),
          points: 41,
          dayName: 'Thu',
        ),
        DailyPoints(
          date: DateTime.now().subtract(const Duration(days: 2)),
          points: 67,
          dayName: 'Fri',
        ),
        DailyPoints(
          date: DateTime.now().subtract(const Duration(days: 1)),
          points: 52,
          dayName: 'Sat',
        ),
        DailyPoints(date: DateTime.now(), points: 38, dayName: 'Sun'),
      ];

      final pointsSummary = PointsSummary(
        totalPoints: 1250,
        todayPoints: 38,
        weeklyPoints: 333,
        monthlyPoints: 1250,
        rank: 12,
        weeklyProgress: 66.5,
        weeklyData: weeklyData,
      );

      final transactions = [
        PointsTransaction(
          id: '1',
          points: 15,
          description: 'Recycled plastic bottles',
          type: TransactionType.earned,
          timestamp: DateTime.now().subtract(const Duration(hours: 2)),
          category: 'Recycling',
        ),
        PointsTransaction(
          id: '2',
          points: 10,
          description: 'Completed eco quiz',
          type: TransactionType.earned,
          timestamp: DateTime.now().subtract(const Duration(hours: 5)),
          category: 'Education',
        ),
        PointsTransaction(
          id: '3',
          points: 8,
          description: 'Used reusable bag',
          type: TransactionType.earned,
          timestamp: DateTime.now().subtract(const Duration(days: 1)),
          category: 'Lifestyle',
        ),
        PointsTransaction(
          id: '4',
          points: 5,
          description: 'Daily check-in',
          type: TransactionType.earned,
          timestamp: DateTime.now().subtract(const Duration(days: 1)),
          category: 'Bonus',
        ),
      ];

      state = state.copyWith(
        pointsSummary: pointsSummary,
        recentTransactions: transactions,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to load dashboard. Please try again.',
      );
    }
  }

  /// Refresh dashboard data
  Future<void> refresh() async {
    await loadDashboard();
  }
}

/// Provider for home state
final homeProvider = StateNotifierProvider<HomeNotifier, HomeState>((ref) {
  return HomeNotifier();
});

/// Provider for points summary
final pointsSummaryProvider = Provider<PointsSummary?>((ref) {
  return ref.watch(homeProvider).pointsSummary;
});

/// Provider for recent transactions
final recentTransactionsProvider = Provider<List<PointsTransaction>>((ref) {
  return ref.watch(homeProvider).recentTransactions;
});
