/// API endpoint constants for EcoPoints
/// All endpoints are read-only for points data
class ApiEndpoints {
  ApiEndpoints._();

  // Base URL - Replace with actual API URL
  static const String baseUrl = 'https://api.ecopoints.app/v1';

  // Auth Endpoints
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String refreshToken = '/auth/refresh';
  static const String logout = '/auth/logout';
  static const String profile = '/auth/profile';

  // Points Endpoints (Read-Only)
  static const String pointsSummary = '/points/summary';
  static const String pointsHistory = '/points/history';
  static const String pointsDaily = '/points/daily';
  static const String pointsWeekly = '/points/weekly';
  static const String pointsMonthly = '/points/monthly';

  // Rewards Endpoints (Read-Only)
  static const String rewards = '/rewards';
  static const String rewardDetail = '/rewards/{id}';
  static const String rewardCategories = '/rewards/categories';

  // Education Endpoints (Read-Only)
  static const String articles = '/education/articles';
  static const String articleDetail = '/education/articles/{id}';
  static const String articleCategories = '/education/categories';
  static const String quizzes = '/education/quizzes';
  static const String quizDetail = '/education/quizzes/{id}';

  // Friends Endpoints
  static const String friends = '/friends';
  static const String addFriend = '/friends/add';
  static const String removeFriend = '/friends/{id}';
  static const String leaderboard = '/friends/leaderboard';
  static const String searchUser = '/users/search';

  // Profile Endpoints
  static const String userProfile = '/users/me';
  static const String updateProfile = '/users/me';
  static const String badges = '/users/me/badges';
  static const String qrCode = '/users/me/qr';

  // Timeout durations
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
}
