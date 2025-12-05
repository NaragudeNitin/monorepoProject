import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:core_app/src/common_handlers/parent_controller.dart';

typedef ControllerCreator<T extends ParentController> = T Function(ParentControllerInput input);

class ControllerProvider<T extends ParentController> extends StatefulWidget {
  final ParentControllerInput input;
  final ControllerCreator<T> create;
  final Widget Function(T controller) builder;

  const ControllerProvider({
    super.key,
    required this.input,
    required this.create,
    required this.builder,
  });

  @override
  State<ControllerProvider<T>> createState() => _ControllerProviderState<T>();
}

class _ControllerProviderState<T extends ParentController> extends State<ControllerProvider<T>> {
  late final T _controller = _createController();
  late final Future<void> _loadFuture = _controller.load();
  
  T _createController() {
    print('ControllerProvider: Creating new controller instance via provider');
    print('ControllerProvider: Template name: ${widget.input.templateName}');
    final controller = widget.create(widget.input);
    print('ControllerProvider: Controller created with hash code: ${controller.hashCode}');
    return controller;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<void>(
      future: _loadFuture,
      builder: (_, __) => Obx(() {
        // Depend on controller.uiVersion so provider rebuilds the subtree
        // ignore: unused_local_variable
        final _ = _controller.uiVersion.value;
        return widget.builder(_controller);
      }),
    );
  }
}


