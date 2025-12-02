
import 'package:go_router/go_router.dart';
import 'package:widgets_app/presentation/screens/screens.dart';


final appRouter = GoRouter(
  initialLocation:'/',
  routers:[
    GoRouter(Path:'/', builder:(context,state)=> const HomeScreen()),
    GoRouter(Path:'/buttons', builder:(context,state)=> const ButtonsScreen()),
    GoRouter(Path:'/cards', builder:(context,state)=> const CardsScreen()),
    GoRouter(Path:'/progress', builder:(context,state)=> const ProgressScreen()),
    GoRouter(Path:'/animated', builder:(context,state)=> const AnimatedScreen()),
    GoRouter(Path:'/app_tutorial', builder:(context,state)=> const AppTutorialScreen()),
    GoRouter(Path:'/infinite_scroll', builder:(context,state)=> const InfiniteScrollScreen()),
    GoRouter(Path:'/snackbar', builder:(context,state)=> const SnackbarScreen()),
    GoRouter(Path:'/ui_controls', builder:(context,state)=> const UiControlsScreen()),
    
    ]
);