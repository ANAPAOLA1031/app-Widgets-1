import 'package:go_router/go_router.dart';
import 'package:widgets_app/presentation/screens/screens.dart';


final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
    GoRoute(path: '/buttons', builder: (context, state) => const ButtonsScreen()),
    GoRoute(path: '/cards', builder: (context, state) => const CardsScreen()),
    GoRoute(path: '/progress', builder: (context, state) => const ProgressScreen()),
    GoRoute(path: '/animated', builder: (context, state) => const AnimatedScreens()),
    GoRoute(path: '/tutorials', builder: (context, state) => AppTutorialScreen()),
    GoRoute(path: '/infinite', builder: (context, state) => const InfiniteScroll()),
    GoRoute(path: '/snackbars', builder: (context, state) => const SnackbarsScreen()),
    GoRoute(path: '/ui_controls', builder: (context, state) => const UiControls()),
    ]);
