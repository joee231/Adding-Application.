import 'package:go_router/go_router.dart';
import '../../features/quiz/presentation/pages/create_quiz_page.dart';
import '../../features/quiz/presentation/pages/enter_token_page.dart';
import '../../features/quiz/presentation/pages/quiz_session_page.dart';
import '../../features/authentication/presentation/pages/login_page.dart';
import '../../features/authentication/presentation/pages/signup_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../../features/splash/presentation/pages/splash_page.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/signup',
        builder: (context, state) => const SignupPage(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfilePage(),
      ),
      GoRoute(
        path: '/create',
        builder: (context, state) => const CreateQuizPage(),
      ),
      GoRoute(
        path: '/join',
        builder: (context, state) => const EnterTokenPage(),
      ),
      GoRoute(
        path: '/quiz/:token',
        builder: (context, state) {
          final token = state.pathParameters['token']!;
          return QuizSessionPage(roomToken: token);
        },
      ),
    ],
  );
}
