import '../models/user/user_model.dart';

class UserService {
  Future<UserModel> getCurrentUser() async {
    // Mocked user; replace with repository/network logic
    await Future<void>.delayed(const Duration(milliseconds: 100));
    return const UserModel(id: 'u_123', email: 'alex@example.com');
  }
}
