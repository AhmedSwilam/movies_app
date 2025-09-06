import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../core/logic_helper/local_data_source.dart';
import '../../../../../core/services/current_user.dart';
import '../../data/model/sign_in_response.dart';
import '../../data/repository/sign_in_repository.dart';

part 'sign_in_state.dart';

class SignInCubit extends Cubit<SignInState> {
  final SignInRepository _signInRepository;
  late UserSignInResponse _loginModel;
  bool isChecked = true;

  SignInCubit({required SignInRepository repository})
      : _signInRepository = repository,
        super(SignInInitial());

  Future<void> login({
    required String userName,
    required String password,
  }) async {
    emit(SignInLoading());

    try {
      final Map<String, dynamic> requestData = {
        "data": {
          "loginAttr": userName,
          "passwordAttr": password,
        }
      };

      final response = await _signInRepository.login(requestData);

      if (response.isSuccess && response.data != null) {
        _loginModel = response.data!;

        // ✅ save before emitting LoggedIn
        await cacheUserData();

        emit(LoggedIn(userModel: _loginModel));
      } else {
        emit(SignInError(
          errorMessage: response.message ?? 'Failed to login',
          fieldErrors: response.propErrors,
        ));
      }
    } catch (e) {
      emit(SignInError(errorMessage: 'Unexpected error: ${e.toString()}'));
    }
  }

  Future<void> cacheUserData() async {
    final sharedPreferences = await SharedPreferences.getInstance();
    final localDataSource = LocalDataSourceImpl(sharedPreferences);

    await localDataSource.setUserLoginResponse(_loginModel);
    await localDataSource.setRememberUser(isChecked);
  }

  /// 🔹 NEW: Restore cached user on app start
  Future<void> checkIfUserLoggedIn() async {
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    LocalDataSourceImpl postLocalDataSource =
    LocalDataSourceImpl(sharedPreferences);

    // Check if user chose "Remember Me"
    final rememberMe = await postLocalDataSource.getRememberUser() ?? false;

    if (rememberMe) {
      // Restore saved user model
      final cachedUser = await postLocalDataSource.getCachedUser();

      if (cachedUser != null) {
        _loginModel = cachedUser;
        // also restore in CurrentUser singleton
        CurrentUser.instance.setCurrentUser(cachedUser);

        emit(LoggedIn(userModel: _loginModel));
        return;
      }
    }

    emit(SignInInitial()); // fallback → go to login screen
  }

}
