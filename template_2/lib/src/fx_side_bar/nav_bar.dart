import 'fx_side_bar.dart';
import 'package:flutter/material.dart';

class NavBar extends StatefulWidget {
  final Color navBarColor;

  final List<FySideBarChildren> fySideBarChildren;
  final FySideBarController fySideBarController;

  const NavBar({
    Key? key,
    required this.fySideBarChildren,
    required this.navBarColor,
    required this.fySideBarController,
  }) : super(key: key);

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  late FySideBarController fySideBarController;

  @override
  Widget build(BuildContext context) {
    return FySideBar(
      fySideBarController: widget.fySideBarController,
      background: widget.navBarColor,
      onControllerCreated: (fySideBarController) {
        this.fySideBarController = fySideBarController;
      },
      children: widget.fySideBarChildren,
    );
  }
}

