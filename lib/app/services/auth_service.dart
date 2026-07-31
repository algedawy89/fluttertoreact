import 'package:get/get.dart';
import '../data/models/user_model.dart';
import '../data/providers/dummy_data.dart';

class AuthService extends GetxService {
  static AuthService get to => Get.find();

  final Rxn<UserModel> _user = Rxn<UserModel>();
  final RxBool _isLoggedIn = true.obs; // Default to true for rich user demo

  UserModel? get currentUser => _user.value;
  bool get isLoggedIn => _isLoggedIn.value;

  @override
  void onInit() {
    super.onInit();
    // Initialize sample user
    _user.value = UserModel.fromJson(DummyData.sampleUserJson);
  }

  void toggleAuthMode() {
    _isLoggedIn.value = !_isLoggedIn.value;
    if (_isLoggedIn.value && _user.value == null) {
      _user.value = UserModel.fromJson(DummyData.sampleUserJson);
    }
  }

  void login(UserModel user) {
    _user.value = user;
    _isLoggedIn.value = true;
  }

  void logout() {
    _isLoggedIn.value = false;
  }
}
