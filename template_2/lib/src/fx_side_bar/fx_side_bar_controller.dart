part of fy_side_bar;

typedef SideBarStateUpdator = void Function(void Function() fn);

class FySideBarController {
  late AnimationController _animationController;
  late Duration _animationDuration;
  late SideBarStateUpdator _stateUpdator;

  bool isOpen = false;
  bool isFreezed = false;
  bool hoverEnabled = true;
  bool tapEnabled = true;

  bool hasMouseFocus = false;

  void _init({
    required AnimationController animationController,
    required Duration animationDuration,
    required SideBarStateUpdator stateUpdator,
  }) {
    _animationController = animationController;
    _animationDuration = animationDuration;
    _stateUpdator = stateUpdator;
  }

  void _onHover(bool value) {
    if (!hoverEnabled || isFreezed) return;
    hoverEnabled = true;
    if (value) {
      open();
      return;
    }

    close();
  }

  void _onTap() {
    if (hoverEnabled || !tapEnabled || isFreezed) return;
    toggle();
  }

  void open() {
    if (isOpen) return;
    isOpen = true;
    _animationController.forward();
    _stateUpdator.call(() {});
  }

  void close() {
    if (!isOpen) return;
    isOpen = false;
    _animationController.reverse();
    _stateUpdator.call(() {});
  }

  void toggle() {
    if (isOpen) {
      close();
    } else {
      open();
    }
  }

  void freeze() {
    isFreezed = true;
  }

  void unFreeze() {
    isFreezed = false;
  }

  void disableHover() {
    hoverEnabled = false;
  }

  void enableHover() {
    hoverEnabled = true;
  }

  void disableTap() {
    tapEnabled = false;
  }

  void enableTap() {
    tapEnabled = true;
  }

  void refrestState(void Function() fn) {
    _stateUpdator.call(fn);
  }
}

