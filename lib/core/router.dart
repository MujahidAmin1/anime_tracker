import 'package:anime_tracker/features/btm_navbar/btm_navbar.dart';
import 'package:anime_tracker/features/ongoing_seasons/view/ongoing_view.dart';
import 'package:anime_tracker/features/search/view.dart';
import 'package:anime_tracker/features/upcoming/view/upcoming_view.dart';
import 'package:go_router/go_router.dart';

final routes = GoRouter(
  initialLocation: '/',
  routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => BtmNavbar()
        ),
        GoRoute(
          path: '/ongoing',
          builder: (context, state) => OngoingAnimeView(),
        ),
        GoRoute(
          path: '/upcoming',
          builder: (context, state) => UpcomingAnimeView(),
        ),
        GoRoute(
          path: '/search', builder: (context, state) => SearchScreen(),
          ),
  ],
);
