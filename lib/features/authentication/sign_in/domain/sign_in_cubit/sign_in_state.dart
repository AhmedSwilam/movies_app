part of 'sign_in_cubit.dart';

sealed class SignInState extends Equatable {
  const SignInState();
}

final class SignInInitial extends SignInState {
  @override
  List<Object> get props => [];
}

class SignInLoading extends SignInState {
  final String? loadingField;

  const SignInLoading({this.loadingField});

  @override
  List<Object?> get props => [loadingField];
}

class SignInError extends SignInState {
  final String errorMessage;
  final Map<String, List<String>>? fieldErrors;

  const SignInError({
    required this.errorMessage,
    this.fieldErrors,
  });

  @override
  List<Object?> get props => [errorMessage, fieldErrors];
}

class LoggedIn extends SignInState {
  final UserSignInResponse userModel;

  const LoggedIn({required this.userModel});

  @override
  List<Object?> get props => [userModel];
}
