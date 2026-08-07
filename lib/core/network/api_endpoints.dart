class ApiEndpoints {
  // Use 10.0.2.2 for emulator or 192.168.1.15 for physical device as requested by user
  static const String host = '192.168.1.5:3000';
  static const String baseUrl = 'http://$host/api';
  static const String socketUrl = 'http://$host';

  // Auth
  static const String signup = '/auth/signup';
  static const String login = '/auth/login';
  static const String refreshToken = '/auth/refresh-token';
  static const String confirmEmail = '/auth/confirm-email';

  // Quiz
  static String createQuestion(String quizCode) => '/quiz/$quizCode/questions';
  static String getQuestions(String quizCode) => '/quiz/$quizCode/questions';
}
