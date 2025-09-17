import 'package:base_bloc_3/common/utils/alice_helper.dart';
import 'package:base_bloc_3/di/di_setup.dart';
import 'package:base_bloc_3/features/core/presentation/pages/core_page.dart';
import 'package:base_bloc_3/routes/app_routes.dart';
import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';
import 'package:base_bloc_3/features/chefilm/presentation/pages/feeds_page.dart';
import 'package:base_bloc_3/features/chefilm/presentation/pages/trending_page.dart';
import 'package:base_bloc_3/features/chefilm/presentation/pages/suggest_movies_page.dart';
import 'package:base_bloc_3/features/chefilm/presentation/pages/top_reviewers_page.dart';
import 'package:base_bloc_3/features/chefilm/presentation/pages/theory_corner_page.dart';
import 'package:base_bloc_3/features/chefilm/presentation/pages/review_detail_page.dart';
import 'package:base_bloc_3/features/chefilm/presentation/pages/profile_page.dart';

@singleton
class AppPages {
  final router = GoRouter(
    initialLocation: Routes.home,
    debugLogDiagnostics: true,
    navigatorKey: getIt<AliceHelper>().navigatorKey,
    routes: [
      GoRoute(
        name: Routes.home,
        path: Routes.home,
        builder: (context, state) => const CorePage(),
      ),
      // Removed template example routes
      // Che Phim routes (placeholder pages)
      GoRoute(
        name: Routes.feeds,
        path: Routes.feeds,
        builder: (context, state) => const FeedsPage(),
      ),
      GoRoute(
        name: Routes.trending,
        path: Routes.trending,
        builder: (context, state) => const TrendingPage(),
      ),
      GoRoute(
        name: Routes.suggest,
        path: Routes.suggest,
        builder: (context, state) => const SuggestMoviesPage(),
      ),
      GoRoute(
        name: Routes.reviewers,
        path: Routes.reviewers,
        builder: (context, state) => const TopReviewersPage(),
      ),
      GoRoute(
        name: Routes.theory,
        path: Routes.theory,
        builder: (context, state) => const TheoryCornerPage(),
      ),
      GoRoute(
        name: Routes.reviewDetail,
        path: '${Routes.reviewDetail}/:id',
        builder: (context, state) => ReviewDetailPage(id: state.pathParameters['id']),
      ),
      GoRoute(
        name: Routes.profile,
        path: Routes.profile,
        builder: (context, state) => const ProfilePage(),
      ),
    ],
  );
}
