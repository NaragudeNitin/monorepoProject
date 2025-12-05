part of fy_side_bar;

typedef AnimatedChildBuilder = Widget Function(
  bool isOpen,
  double value,
  double openStateWidth,
  double closedStateWidth,
  Widget? child,
);

class FySideBarChildren {}

class FySideBarAnimatedChild extends FySideBarChildren {
  final EdgeInsets? padding;
  final EdgeInsets? margin;
  final AnimatedChildBuilder builder;
  final Widget? child;

  FySideBarAnimatedChild({
    this.padding,
    this.margin,
    this.child,
    required this.builder,
  });
}

class FySideBarChild extends FySideBarChildren {
  final EdgeInsets? padding;
  final EdgeInsets? margin;
  final Widget child;

  FySideBarChild({this.padding, this.margin, required this.child});
}

class FySideBarNavigationMenu extends FySideBarChildren {
  final EdgeInsets? padding;
  final EdgeInsets? margin;
  final List<FyNavigationItem> items;

  FySideBarNavigationMenu({
    this.padding,
    this.margin,
    required this.items,
  });
}

class FyNavigationItem {
  final EdgeInsets? padding;
  final String routePath;
  final String? iconPath;
  final IconData? iconData;
  final Color activeColor;
  final Color activeBgColor;
  final String title;
  final double renderTitleAfter;
  final double spacing;
  final String eventName;
  final Map<String, dynamic>? parameters;

  FyNavigationItem({
    this.padding,
    required this.routePath,
    this.iconPath,
    this.iconData,
    required this.activeColor,
    required this.activeBgColor,
    required this.title,
    this.renderTitleAfter = 0.2,
    this.spacing = 8,
    this.eventName = '',
    this.parameters,
  }) : assert(
          iconPath != null || iconData != null,
          'Provide either iconPath (asset) or iconData (IconData).',
        );

  Widget _build({
    required bool isOpen,
    required double value,
    required double openStateWidth,
    required double closedStateWidth,
    required String currentRoute,
  }) {
    FySideBarAnimatedChild fySideBarAnimatedChild = _animatedNavigationTile(
      currentRoute: currentRoute,
    );

    return fySideBarAnimatedChild.builder.call(
      isOpen,
      value,
      openStateWidth,
      closedStateWidth,
      null,
    );
  }

  FySideBarAnimatedChild _animatedNavigationTile({
    required String currentRoute,
  }) {
    // Check if current route matches this item's route path
    // Also handle cases where route might have query params or fragments
    bool isActive = currentRoute == routePath ||
        currentRoute.startsWith('$routePath/') ||
        currentRoute.startsWith('$routePath?') ||
        currentRoute.startsWith('$routePath#');
    return FySideBarAnimatedChild(
      builder: (isOpen, value, openStateWidth, closedStateWidth, _) {
        return Container(
          height: 56,
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
          child: Builder(
            builder: (context) {
              // Get inactive color from theme
              final theme = ThemeHandler.currentTheme;
              final headingColor = theme.headingColor;
              final inactiveColor = headingColor.withValues(alpha: 0.6);

              return InkWell(
                // onTap: () => FyUi.trackAnalytics(
                //   eventName: eventName,
                //   parameters: parameters,
                //   onPressed: () => context.go(routePath),
                // ),
                onTap: () => context.go(routePath),
                child: FySideBarWidgets.container(
                  height: 56,
                  borderRadius: 6,
                  color:
                      isActive ? activeBgColor.withValues(alpha: 0.15) : null,
                  child: Row(
                    children: [
                      Container(
                        height: 28,
                        width: 28,
                        margin: const EdgeInsets.only(left: 6),
                        child: Center(
                          child: iconData != null
                              ? Icon(
                                  iconData,
                                  size: 28,
                                  color: isActive ? activeColor : inactiveColor,
                                )
                              : Image.asset(
                                  iconPath!,
                                  width: 28,
                                  height: 28,
                                  color: isActive ? activeColor : inactiveColor,
                                ),
                        ),
                      ),
                      if (isOpen && value > renderTitleAfter)
                        Flexible(
                          child: FySideBarWidgets.animatedWidget(
                            value: value,
                            child: FySideBarWidgets.text(
                              title,
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                              color: isActive ? activeColor : inactiveColor,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
