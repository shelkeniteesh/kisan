import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kisan/presentation/home/pages/home_page.dart';
import 'package:kisan/presentation/market/pages/markets_page.dart';
import 'package:kisan/presentation/watchlist/pages/watchlist_page.dart';
import 'package:kisan/presentation/commodity/pages/commodity_details_page.dart';

// Placeholder for screens
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('Profile Screen')),
    );
  }
}

class AppRouter {
  late final GoRouter router;

  AppRouter() {
    router = GoRouter(
      initialLocation: '/home',
      routes: [
        StatefulShellRoute.indexedStack(
          builder: (context, state, navigationShell) {
            return ScaffoldWithNavBar(
                navigationShell: navigationShell, child: navigationShell);
          },
          branches: <StatefulShellBranch>[
            StatefulShellBranch(
              initialLocation: '/home',
              routes: <RouteBase>[
                GoRoute(
                  path: '/home',
                  builder: (context, state) => const HomePage(),
                  routes: [
                    GoRoute(
                      path: 'commodity/:id',
                      builder: (context, state) => CommodityDetailsPage(
                        commodityId: state.pathParameters['id']!,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            StatefulShellBranch(
              routes: <RouteBase>[
                GoRoute(
                  path: '/markets',
                  builder: (context, state) => const MarketsPage(),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: <RouteBase>[
                GoRoute(
                  path: '/watchlist',
                  builder: (context, state) => const WatchlistPage(),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: <RouteBase>[
                GoRoute(
                  path: '/profile',
                  builder: (context, state) => const ProfileScreen(),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

class ScaffoldWithNavBar extends StatelessWidget {
  const ScaffoldWithNavBar({
    required this.navigationShell,
    required this.child,
    super.key,
  });

  final StatefulNavigationShell navigationShell;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.store), // Market icon
            label: 'Markets',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite), // Watchlist icon
            label: 'Watchlist',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person), // Profile icon
            label: 'Profile',
          ),
        ],
        currentIndex: navigationShell.currentIndex,
        selectedItemColor: Colors.amber[800], // Accent color
        onTap: (int index) {
          navigationShell.goBranch(index);
        },
        type: BottomNavigationBarType.fixed, // Ensures all labels are visible
      ),
    );
  }
}
