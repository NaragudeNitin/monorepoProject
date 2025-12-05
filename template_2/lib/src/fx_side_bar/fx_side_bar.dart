library fy_side_bar;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:core_app/src/theme/theme_handler.dart';
import 'package:fx_components/fx_components.dart';

part 'fx_side_bar_children.dart';
part 'fx_side_bar_controller.dart';
part 'fx_side_bar_widgets.dart';

typedef SideBarControllerCreationCallBack = void Function(
    FySideBarController fySideBarController);

class FySideBar extends StatefulWidget {
  final double openStateWidth;
  final double closedStateWidth;
  final Color? shadowColor;
  final List<FySideBarChildren> children;
  final Color? background;
  final Duration animationDuration;
  final SideBarControllerCreationCallBack? onControllerCreated;
  final FySideBarController fySideBarController;

  final Offset? offeset;
  const FySideBar({
    Key? key,
    this.openStateWidth = 200,
    this.closedStateWidth = 64,
    this.shadowColor,
    required this.children,
    this.background = const Color(0xFF2B2F36),
    this.animationDuration = const Duration(milliseconds: 500),
    this.onControllerCreated,
    required this.fySideBarController,
    this.offeset,
  }) : super(key: key);

  @override
  State<FySideBar> createState() => _FySideBarState();
}

class _FySideBarState extends State<FySideBar>
    with SingleTickerProviderStateMixin {
  @override
  void initState() {
    widget.fySideBarController._init(
      animationController: AnimationController(
        vsync: this,
        duration: widget.animationDuration,
      ),
      animationDuration: widget.animationDuration,
      stateUpdator: setState,
    );

    widget.onControllerCreated?.call(widget.fySideBarController);

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      child: Row(
        children: [
          MouseRegion(
            onEnter: (_) => widget.fySideBarController.hasMouseFocus = true,
            onExit: (_) => widget.fySideBarController.hasMouseFocus = false,
            child: InkWell(
              onHover: widget.fySideBarController._onHover,
              onTap: widget.fySideBarController._onTap,
              child: AnimatedContainer(
                margin: widget.fySideBarController.isOpen
                    ? const EdgeInsets.only(left: 8, top: 8, bottom: 8)
                    : EdgeInsets.zero,
                width: widget.fySideBarController.isOpen
                    ? widget.openStateWidth
                    : widget.closedStateWidth,
                height: widget.fySideBarController.isOpen
                    ? MediaQuery.of(context).size.height - 16
                    : MediaQuery.of(context).size.height,
                curve: Curves.easeInOut,
                duration: widget.fySideBarController._animationDuration,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: widget.background,
                  borderRadius: widget.fySideBarController.isOpen
                      ? BorderRadius.circular(16)
                      : BorderRadius.zero,
                  border: widget.fySideBarController.isOpen
                      ? Border.all(
                          color: Theme.of(context).colorScheme.outlineVariant,
                          width: 1,
                        )
                      : null,
                ),
                child: Column(
                  children: widget.children.map((e) => _tile(e)).toList(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tile(FySideBarChildren child) {
    return Builder(
      builder: (context) {
        switch (child.runtimeType) {
          case FySideBarAnimatedChild:
            FySideBarAnimatedChild animatedChild =
                child as FySideBarAnimatedChild;
            return AnimatedBuilder(
              animation: widget.fySideBarController._animationController,
              builder: (context, _) {
                return Container(
                  margin: animatedChild.margin,
                  padding: animatedChild.padding,
                  child: child.builder.call(
                    widget.fySideBarController.isOpen,
                    widget.fySideBarController._animationController.value,
                    widget.openStateWidth,
                    widget.closedStateWidth,
                    animatedChild.child,
                  ),
                );
              },
            );
          case FySideBarChild:
            FySideBarChild unanimatedChild = child as FySideBarChild;
            return Container(
              padding: unanimatedChild.padding,
              margin: unanimatedChild.margin,
              child: unanimatedChild.child,
            );
          case FySideBarNavigationMenu:
            FySideBarNavigationMenu navigationChild =
                child as FySideBarNavigationMenu;
            return _buildNavigationMenu(navigationChild);
          default:
            return Container();
        }
      },
    );
  }

  Widget _buildNavigationMenu(FySideBarNavigationMenu fySideBarNavigationMenu) {
    return AnimatedBuilder(
      animation: widget.fySideBarController._animationController,
      builder: (context, child) {
        // Listen to GoRouter for route changes
        final router = GoRouter.of(context);
        return ListenableBuilder(
          listenable: router.routerDelegate,
          builder: (context, _) {
            // Get current route location
            final currentRoute = GoRouterState.of(context).uri.path;

            return Container(
              padding: fySideBarNavigationMenu.padding,
              margin: fySideBarNavigationMenu.margin,
              child: Column(
                children: fySideBarNavigationMenu.items
                    .map(
                      (item) => item._build(
                        isOpen: widget.fySideBarController.isOpen,
                        value: widget
                            .fySideBarController._animationController.value,
                        openStateWidth: widget.openStateWidth,
                        closedStateWidth: widget.closedStateWidth,
                        currentRoute: currentRoute,
                      ),
                    )
                    .toList(),
              ),
            );
          },
        );
      },
    );
  }
}

