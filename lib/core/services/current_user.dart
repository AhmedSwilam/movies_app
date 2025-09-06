
import '../../features/authentication/sign_in/data/model/sign_in_response.dart';

enum UserType { customer, provider }

class CurrentUser {
  CurrentUser._();

  static final CurrentUser instance = CurrentUser._();

  UserSignInResponse? _userModel;

  UserSignInResponse? get userModel => _userModel;

  void setCurrentUser(UserSignInResponse user) {
    if (_userModel == null) {
      _userModel = user;
    } else {
      _userModel = _userModel!;
    }
  }

  void logOut() {
    _userModel = null;
  }
}
