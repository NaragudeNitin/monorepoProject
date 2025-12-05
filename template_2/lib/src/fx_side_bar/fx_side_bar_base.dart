import 'dart:developer';

import 'fx_side_bar.dart';
import 'nav_bar.dart';
import 'fx_bottom_nav.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Responsive breakpoints
enum ScreenSize {
  mobile, // < 600px
  tablet, // 600-899px
  desktop, // >= 900px
}

class FySideBarBase extends StatefulWidget {
  ///Optional header widget could be passed through[headerAppBar]
  final Widget? headerAppBar;

  ///Non null child should be passed
  final Widget child;
  final Color navBarColor;
  final Color backgroundColor;

  ///List of [FySideBarChildren] should be passed for rendering side bar children.
  final List<FySideBarChildren> navBarChildren;

  /// [FySideBarController] to control side bar animation
  final FySideBarController fySideBarController;

  ///This class acts as the base class for the responsive inverted L home screen.
  const FySideBarBase({
    super.key,
    required this.child,
    required this.navBarChildren,
    this.headerAppBar,
    required this.navBarColor,
    required this.fySideBarController,
    Color? backgroundColor,
  }) : backgroundColor = backgroundColor ?? const Color(0xFFF5F5F5);

  @override
  State<FySideBarBase> createState() => _FySideBarBaseState();
}

class _FySideBarBaseState extends State<FySideBarBase>
    with AutomaticKeepAliveClientMixin {
  /// Determine screen size based on width
  ScreenSize _getScreenSize(double width) {
    if (width < 600) return ScreenSize.mobile;
    if (width < 900) return ScreenSize.tablet;
    return ScreenSize.desktop;
  }

  @override
  Widget build(BuildContext context) {
    log('message: ${widget.backgroundColor}');
    super.build(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final screenSize = _getScreenSize(constraints.maxWidth);

        switch (screenSize) {
          case ScreenSize.mobile:
            return _buildMobileLayout(context);
          case ScreenSize.tablet:
            return _buildTabletLayout(context);
          case ScreenSize.desktop:
            return _buildDesktopLayout(context);
        }
      },
    );
  }

  /// Mobile layout: Bottom navigation bar, no sidebar
  Widget _buildMobileLayout(BuildContext context) {
    final size = MediaQuery.of(context).size;
    const headerHeight = 64.0;
    final currentRoute = GoRouterState.of(context).uri.path;
    final currentIndex = FyBottomNav.indexFromRoute(currentRoute);

    // Only show bottom nav for routes that are in the bottom nav items
    final showBottomNav = currentIndex >= 0;

    return Scaffold(
      backgroundColor: widget.backgroundColor,
      body: Stack(
        children: [
          // Full-width header at the top
          Positioned(
            left: 0,
            top: 0,
            child: SizedBox(
              width: size.width,
              height: headerHeight,
              child: widget.headerAppBar ?? const SizedBox(),
            ),
          ),
          // Main content area (below header, above bottom nav)
          Positioned(
            top: headerHeight,
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              color: widget.backgroundColor,
              child: widget.child,
            ),
          ),
        ],
      ),
      bottomNavigationBar: showBottomNav
          ? FyBottomNav(
              currentIndex: currentIndex,
              onTap: (index) {
                final route = FyBottomNav.routeForIndex(index);
                context.go(route);
              },
            )
          : null,
    );
  }

  /// Tablet layout: Collapsed sidebar (icons only)
  Widget _buildTabletLayout(BuildContext context) {
    final size = MediaQuery.of(context).size;
    const headerHeight = 64.0;
    const sidebarWidth = 64.0;
    final ch = size.height - headerHeight;
    final cw = (size.width - sidebarWidth).clamp(0.0, double.infinity);

    return Scaffold(
      backgroundColor: widget.backgroundColor,
      body: Stack(
        children: [
          // Full-width header at the top
          Positioned(
            left: 0,
            top: 0,
            child: SizedBox(
              width: size.width,
              height: headerHeight,
              child: widget.headerAppBar ?? const SizedBox(),
            ),
          ),
          // Main content area (below header, to the right of sidebar)
          Positioned(
            top: headerHeight,
            left: sidebarWidth,
            child: Container(
              height: ch > 0 ? ch : 0,
              width: cw,
              color: widget.backgroundColor,
              child: widget.child,
            ),
          ),
          // Collapsed sidebar (below header, on the left)
          Positioned(
            left: 0,
            top: headerHeight,
            child: SizedBox(
              height: ch,
              child: NavBar(
                fySideBarController: widget.fySideBarController,
                navBarColor: widget.navBarColor,
                fySideBarChildren: widget.navBarChildren,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Desktop layout: Full sidebar
  Widget _buildDesktopLayout(BuildContext context) {
    final size = MediaQuery.of(context).size;
    const headerHeight = 64.0;
    const sidebarWidth = 64.0;
    final ch = size.height - headerHeight;
    final cw = (size.width - sidebarWidth).clamp(0.0, double.infinity);

    return Scaffold(
      backgroundColor: widget.backgroundColor,
      body: Stack(
        children: [
          // Full-width header at the top
          Positioned(
            left: 0,
            top: 0,
            child: SizedBox(
              width: size.width,
              height: headerHeight,
              child: widget.headerAppBar ?? const SizedBox(),
            ),
          ),
          // Main content area (below header, to the right of sidebar)
          Positioned(
            top: headerHeight,
            left: sidebarWidth,
            child: Container(
              height: ch > 0 ? ch : 0,
              width: cw,
              color: widget.backgroundColor,
              child: widget.child,
            ),
          ),
          // Sidebar (below header, on the left)
          Positioned(
            left: 0,
            top: headerHeight,
            child: SizedBox(
              height: ch,
              child: NavBar(
                fySideBarController: widget.fySideBarController,
                navBarColor: widget.navBarColor,
                fySideBarChildren: widget.navBarChildren,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}

