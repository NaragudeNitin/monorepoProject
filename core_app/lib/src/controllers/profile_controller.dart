import 'package:get/get.dart';
import '../common_handlers/parent_controller.dart';
import 'package:service_layer/service_layer.dart';
import '../common_handlers/base_child_controller.dart';
import '../models/view/profile_model.dart';

class ProfileInfoController extends BaseChildController<ProfileController> {
  ProfileInfoController(super.parent) {
    _userService = UserService();
  }

  late final UserService _userService;
  final RxString name = ''.obs;
  final RxString email = ''.obs;
  final RxString avatarUrl = ''.obs;
  final Rx<ProfileModel?> viewModel = Rx<ProfileModel?>(null);

  @override
  Future<void> load() async {
    final user = await _userService.getCurrentUser();
    name.value = user.email.split('@').first;
    email.value = user.email;
    avatarUrl.value = 'https://i.pravatar.cc/150?u=${user.id}';
  }
}

class ProfileController extends ParentController {
  ProfileController(super.input);

  late final ProfileInfoController infoController = ProfileInfoController(this);
  late final ActionService _actionService = ActionService();
  late final RefreshService _refreshService = RefreshService();

  final RxString name = ''.obs;
  final RxString email = ''.obs;
  final RxString avatarUrl = ''.obs;
  final Rx<ProfileModel?> viewModel = Rx<ProfileModel?>(null);
  
  // Refresh functionality
  final RxInt refreshCount = 0.obs;
  
  /// Refresh the screen data
  Future<void> onRefresh() async {
    await _refreshService.refresh<void>(
      load: () async => await load(),
      after: (_) {
        refreshCount.value++;
        markNeedsBuild();
      },
    );
  }
  
  /// Get the current refresh count for display
  int getRefreshCount() => refreshCount.value;
  
  /// Execute a profile action (e.g., FAB button)
  String executeAction() {
    return _actionService.executeProfileAction();
  }

  @override
  Future<void> load() async {
    await infoController.load();
    name.value = infoController.name.value;
    email.value = infoController.email.value;
    avatarUrl.value = infoController.avatarUrl.value;
    viewModel.value = ProfileModel(name: name.value, email: email.value, avatarUrl: avatarUrl.value);
    markNeedsBuild();
  }
}


