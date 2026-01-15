import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/article.dart';
import '../../domain/entities/quiz.dart';

/// Education state for managing educational content
class EducationState {
  final List<Article> articles;
  final List<EducationCategory> categories;
  final List<Quiz> quizzes;
  final String? selectedCategory;
  final String searchQuery;
  final bool isLoading;
  final String? error;

  const EducationState({
    this.articles = const [],
    this.categories = const [],
    this.quizzes = const [],
    this.selectedCategory,
    this.searchQuery = '',
    this.isLoading = false,
    this.error,
  });

  EducationState copyWith({
    List<Article>? articles,
    List<EducationCategory>? categories,
    List<Quiz>? quizzes,
    String? selectedCategory,
    String? searchQuery,
    bool? isLoading,
    String? error,
  }) {
    return EducationState(
      articles: articles ?? this.articles,
      categories: categories ?? this.categories,
      quizzes: quizzes ?? this.quizzes,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      searchQuery: searchQuery ?? this.searchQuery,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }

  List<Article> get filteredArticles {
    var filtered = articles;

    if (selectedCategory != null && selectedCategory != 'all') {
      filtered = filtered.where((a) => a.category == selectedCategory).toList();
    }

    if (searchQuery.isNotEmpty) {
      final query = searchQuery.toLowerCase();
      filtered = filtered
          .where(
            (a) =>
                a.title.toLowerCase().contains(query) ||
                a.summary.toLowerCase().contains(query) ||
                a.tags.any((t) => t.toLowerCase().contains(query)),
          )
          .toList();
    }

    return filtered;
  }
}

/// Education notifier for managing education content
class EducationNotifier extends StateNotifier<EducationState> {
  EducationNotifier() : super(const EducationState()) {
    loadContent();
  }

  Future<void> loadContent() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      await Future.delayed(const Duration(seconds: 1));

      final categories = [
        const EducationCategory(
          id: 'all',
          name: 'All',
          color: '#4CAF50',
          articleCount: 6,
        ),
        const EducationCategory(
          id: 'plastic',
          name: 'Plastic Waste',
          iconName: 'recycling',
          color: '#2196F3',
          articleCount: 2,
        ),
        const EducationCategory(
          id: 'recycling',
          name: 'Recycling',
          iconName: 'loop',
          color: '#4CAF50',
          articleCount: 2,
        ),
        const EducationCategory(
          id: 'sustainability',
          name: 'Sustainability',
          iconName: 'eco',
          color: '#8BC34A',
          articleCount: 2,
        ),
      ];

      final articles = [
        Article(
          id: '1',
          title: 'Understanding Plastic Pollution',
          summary:
              'Learn about the impact of plastic waste on our environment and what we can do about it.',
          content:
              'Plastic pollution has become one of the most pressing environmental issues...',
          category: 'plastic',
          readTimeMinutes: 5,
          publishedAt: DateTime.now().subtract(const Duration(days: 2)),
          tags: ['plastic', 'pollution', 'environment'],
          viewCount: 1250,
        ),
        Article(
          id: '2',
          title: 'How to Start Recycling at Home',
          summary:
              'A beginner\'s guide to setting up an effective recycling system in your household.',
          content: 'Recycling at home is easier than you might think...',
          category: 'recycling',
          readTimeMinutes: 8,
          publishedAt: DateTime.now().subtract(const Duration(days: 5)),
          tags: ['recycling', 'home', 'tips'],
          viewCount: 890,
        ),
        Article(
          id: '3',
          title: 'The Future of Sustainable Living',
          summary:
              'Explore innovative solutions and technologies shaping a greener tomorrow.',
          content: 'Sustainable living is no longer just a trend...',
          category: 'sustainability',
          readTimeMinutes: 10,
          publishedAt: DateTime.now().subtract(const Duration(days: 1)),
          tags: ['sustainability', 'future', 'innovation'],
          viewCount: 2100,
        ),
        Article(
          id: '4',
          title: 'Single-Use Plastics: What to Avoid',
          summary:
              'Identify common single-use plastics and discover eco-friendly alternatives.',
          content: 'Single-use plastics are everywhere in our daily lives...',
          category: 'plastic',
          readTimeMinutes: 6,
          publishedAt: DateTime.now().subtract(const Duration(days: 7)),
          tags: ['plastic', 'alternatives', 'daily life'],
          viewCount: 1560,
        ),
        Article(
          id: '5',
          title: 'Community Recycling Programs',
          summary:
              'How local initiatives are making a big impact on waste reduction.',
          content:
              'Community-led recycling programs have proven to be highly effective...',
          category: 'recycling',
          readTimeMinutes: 7,
          publishedAt: DateTime.now().subtract(const Duration(days: 10)),
          tags: ['community', 'recycling', 'programs'],
          viewCount: 720,
        ),
        Article(
          id: '6',
          title: 'Green Energy Basics',
          summary:
              'An introduction to renewable energy sources and their benefits.',
          content: 'Green energy is becoming increasingly accessible...',
          category: 'sustainability',
          readTimeMinutes: 12,
          publishedAt: DateTime.now().subtract(const Duration(days: 3)),
          tags: ['energy', 'renewable', 'green'],
          viewCount: 1800,
        ),
      ];

      final quizzes = [
        const Quiz(
          id: '1',
          title: 'Recycling Knowledge Test',
          description: 'Test your knowledge about recycling practices',
          category: 'recycling',
          questions: [],
          totalPoints: 50,
          passingScore: 35,
          isCompleted: false,
          difficulty: 'Easy',
        ),
        const Quiz(
          id: '2',
          title: 'Plastic Pollution Quiz',
          description: 'How much do you know about plastic pollution?',
          category: 'plastic',
          questions: [],
          totalPoints: 75,
          passingScore: 50,
          isCompleted: true,
          userScore: 60,
          difficulty: 'Medium',
        ),
      ];

      state = state.copyWith(
        articles: articles,
        categories: categories,
        quizzes: quizzes,
        selectedCategory: 'all',
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: 'Failed to load content');
    }
  }

  void selectCategory(String categoryId) {
    state = state.copyWith(selectedCategory: categoryId);
  }

  void updateSearch(String query) {
    state = state.copyWith(searchQuery: query);
  }

  Future<void> refresh() async {
    await loadContent();
  }
}

final educationProvider =
    StateNotifierProvider<EducationNotifier, EducationState>((ref) {
      return EducationNotifier();
    });
