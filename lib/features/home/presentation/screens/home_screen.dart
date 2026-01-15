import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/eco_card.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../providers/home_provider.dart';
import '../widgets/points_card.dart';
import '../widgets/progress_chart.dart';
import '../widgets/daily_summary.dart';

/// Home screen with dashboard showing points and progress
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final homeState = ref.watch(homeProvider);
    final user = ref.watch(currentUserProvider);
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: homeState.isLoading
            ? const LoadingWidget(message: 'Loading dashboard...')
            : RefreshIndicator(
                onRefresh: () => ref.read(homeProvider.notifier).refresh(),
                color: AppColors.primaryGreen,
                child: CustomScrollView(
                  slivers: [
                    // App bar with greeting
                    SliverToBoxAdapter(
                      child: Container(
                        decoration: const BoxDecoration(
                          gradient: AppColors.primaryGradient,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        _getGreeting(),
                                        style: TextStyle(
                                          color: AppColors.white.withValues(
                                            alpha: 0.9,
                                          ),
                                          fontSize: 14,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        user?.name ?? 'Eco Warrior',
                                        style: const TextStyle(
                                          color: AppColors.white,
                                          fontSize: 24,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                  // Notification icon
                                  Container(
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                      color: AppColors.white.withValues(
                                        alpha: 0.2,
                                      ),
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.notifications_outlined,
                                      color: AppColors.white,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 20),
                              // Main points card
                              if (homeState.pointsSummary != null)
                                MainPointsCard(
                                  totalPoints:
                                      homeState.pointsSummary!.totalPoints,
                                  rank: homeState.pointsSummary!.rank,
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    // Content
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Quick stats
                            if (homeState.pointsSummary != null) ...[
                              Row(
                                children: [
                                  Expanded(
                                    child: StatCard(
                                      value:
                                          '${homeState.pointsSummary!.todayPoints}',
                                      label: 'Today',
                                      icon: Icons.today,
                                      iconColor: AppColors.info,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: StatCard(
                                      value:
                                          '${homeState.pointsSummary!.weeklyPoints}',
                                      label: 'This Week',
                                      icon: Icons.date_range,
                                      iconColor: AppColors.success,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 24),

                              // Weekly progress chart
                              Text(
                                'Weekly Progress',
                                style: theme.textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 16),
                              WeeklyProgressChart(
                                weeklyData: homeState.pointsSummary!.weeklyData,
                              ),
                              const SizedBox(height: 24),
                            ],

                            // Recent activity
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Recent Activity',
                                  style: theme.textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                TextButton(
                                  onPressed: () {
                                    // Navigate to full history
                                  },
                                  child: const Text('See All'),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),

                            // Transaction list
                            ...homeState.recentTransactions.map((transaction) {
                              return TransactionTile(transaction: transaction);
                            }),

                            const SizedBox(
                              height: 80,
                            ), // Bottom padding for nav bar
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning 👋';
    if (hour < 17) return 'Good Afternoon 👋';
    return 'Good Evening 👋';
  }
}
