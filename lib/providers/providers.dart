import 'package:provider/single_child_widget.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../features/authentication/sign_in/domain/sign_in_cubit/sign_in_cubit.dart';
import 'injection_container.dart';

List<SingleChildWidget> kBlocProviders = [
  BlocProvider(create: (_) => sl<SignInCubit>()),

];
