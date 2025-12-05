import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';

typedef SafeWidgetBuilder = Widget Function();

class SafeObx extends StatefulWidget {
  const SafeObx(this.builder, {Key? key}) : super(key: key);

  final SafeWidgetBuilder builder;

  @override
  State<SafeObx> createState() => _SafeObxState();
}

class _SafeObxState extends State<SafeObx> {
  final RxNotifier _observer = RxNotifier();
  late final StreamSubscription _subscription;

  @override
  void initState() {
    super.initState();
    _subscription = _observer.listen(_updateTree, cancelOnError: false);
  }

  void _updateTree(dynamic _) {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    _subscription.cancel();
    _observer.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _SafeRx.notifyChildren<Widget>(_observer, widget.builder);
  }
}

class _SafeRx {
  static T notifyChildren<T>(RxNotifier observer, ValueGetter<T> builder) {
    final oldObserver = RxInterface.proxy;
    RxInterface.proxy = observer;

    final result = builder();

    if (!observer.canUpdate) {
      RxInterface.proxy = oldObserver;
      return result;
    }

    RxInterface.proxy = oldObserver;
    return result;
  }
}
