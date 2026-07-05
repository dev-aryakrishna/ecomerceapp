import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ecomerceapp/l10n/app_localizations.dart';
import 'package:ecomerceapp/core/themes/app_colors.dart';
import 'package:ecomerceapp/router/route_names.dart';

/// Bottom-navigation shell wrapping the router's nested (tab) routes.
///
/// BUG FIX: the tabs are top-level `ShellRoute` destinations reached with
/// `context.go()`, which *replaces* the current route instead of pushing
/// it. That means there is no back-stack between tabs — so previously,
/// pressing the hardware/gesture back button while on Cart, Orders,
/// Categories, or Account closed the whole app instead of returning to
/// Home, because there was nothing left for the router to pop.
///
/// Fixed by intercepting the pop with [PopScope]: back now returns to the
/// Home tab first, and only exits the app from Home — the behavior users
/// expect from any tabbed app (matches Flipkart, Amazon, etc).
///
/// Also fixed: `_currentIndex` used to be local `setState` that only ever
/// changed when the user tapped a nav item, so it could fall out of sync
/// with the actual route (e.g. after a deep link, or `context.go` called
/// from outside the nav bar). It's now derived from the router's
/// [currentLocation] on every rebuild instead.
class MainScreen extends StatelessWidget {
  final Widget child;
  final String currentLocation;

  const MainScreen({
    super.key,
    required this.child,
    required this.currentLocation,
  });

  static const _routes = [
    RouteNames.store,
    RouteNames.categories,
    RouteNames.cart,
    RouteNames.orders,
    RouteNames.account,
  ];

  int get _currentIndex {
    final index = _routes.indexWhere(
      (route) => currentLocation.startsWith(route),
    );
    return index == -1 ? 0 : index;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final currentIndex = _currentIndex;
    final isHome = currentIndex == 0;

    return PopScope(
      // Only let the system pop (and exit the app) when we're already on
      // the Home tab. Everywhere else, back should surface Home first.
      canPop: isHome,
      onPopInvoked: (didPop) {
        if (didPop) return;
        context.go(RouteNames.store);
      },
      child: Scaffold(
        body: child,
        bottomNavigationBar: DecoratedBox(
          decoration: BoxDecoration(
            color: context.colors.surface,
            border: Border(top: BorderSide(color: context.colors.divider)),
          ),
          child: SafeArea(
            child: BottomNavigationBar(
              currentIndex: currentIndex,
              onTap: (index) {
                if (index == currentIndex) return;
                context.go(_routes[index]);
              },
              backgroundColor: Colors.transparent,
              elevation: 0,
              items: [
                BottomNavigationBarItem(
                  icon: const Icon(Icons.home_outlined),
                  activeIcon: const Icon(Icons.home_rounded),
                  label: l10n.store,
                ),
                BottomNavigationBarItem(
                  icon: const Icon(Icons.grid_view_outlined),
                  activeIcon: const Icon(Icons.grid_view_rounded),
                  label: l10n.categories,
                ),
                BottomNavigationBarItem(
                  icon: const Icon(Icons.shopping_cart_outlined),
                  activeIcon: const Icon(Icons.shopping_cart_rounded),
                  label: l10n.cart,
                ),
                BottomNavigationBarItem(
                  icon: const Icon(Icons.receipt_long_outlined),
                  activeIcon: const Icon(Icons.receipt_long_rounded),
                  label: l10n.orders,
                ),
                BottomNavigationBarItem(
                  icon: const Icon(Icons.person_outline_rounded),
                  activeIcon: const Icon(Icons.person_rounded),
                  label: l10n.account,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
