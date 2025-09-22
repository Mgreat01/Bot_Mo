import 'package:go_router/go_router.dart';
import 'pages/chatPage.dart';

final GoRouter router = GoRouter(
  routes: [
    GoRoute(
      path: '/chat',
      name: 'chat',
      builder: (context, state) => const ChatPage(),
    ),
  ],
);
