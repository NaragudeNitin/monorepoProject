import 'package:flutter/material.dart';

/// A padding convenience widget that computes symmetric/given edges with
/// sensible defaults.
class PaddingWrapper extends StatelessWidget {
  const PaddingWrapper({
    super.key,
    this.left,
    this.right,
    this.top,
    this.bottom,
    this.hPadding,
    this.vPadding,
    this.all,
    required this.child,
  });

  final double? left;
  final double? right;
  final double? top;
  final double? bottom;
  final double? hPadding;
  final double? vPadding;
  final double? all;
  final Widget child;

  EdgeInsets _getPadding(BuildContext context) {
    return EdgeInsets.only(
      left:
          left ??
          hPadding ??
          all ??
          16 /* ThemeHandler.currentTheme.defaultPadding */,
      right:
          right ??
          hPadding ??
          all ??
          16 /* ThemeHandler.currentTheme.defaultPadding */,
      top: top ?? vPadding ?? all ?? 0,
      bottom: bottom ?? vPadding ?? all ?? 0,
    );
  }

  @override
  Widget build(BuildContext activeCardContext) {
    return Padding(padding: _getPadding(activeCardContext), child: child);
  }
}

/// Sliver variant of [PaddingWrapper].
class SliverPaddingWrapper extends StatelessWidget {
  const SliverPaddingWrapper({
    super.key,
    this.left,
    this.right,
    this.top,
    this.bottom,
    this.hPadding,
    this.vPadding,
    this.all,
    required this.sliver,
  });

  final double? left;
  final double? right;
  final double? top;
  final double? bottom;
  final double? hPadding;
  final double? vPadding;
  final double? all;
  final Widget sliver;

  EdgeInsets _getPadding(BuildContext context) {
    return EdgeInsets.only(
      left:
          left ??
          hPadding ??
          all ??
          16 /* ThemeHandler.currentTheme.defaultPadding */,
      right:
          right ??
          hPadding ??
          all ??
          16 /* ThemeHandler.currentTheme.defaultPadding */,
      top: top ?? vPadding ?? all ?? 0,
      bottom: bottom ?? vPadding ?? all ?? 0,
    );
  }

  @override
  Widget build(BuildContext activeCardContext) {
    return SliverPadding(
      padding: _getPadding(activeCardContext),
      sliver: sliver,
    );
  }
}
