import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:moviesapp/providers/injection_container.dart';
import 'package:moviesapp/providers/providers.dart';
import 'package:requests_inspector/requests_inspector.dart';

import 'constants/app-constant.dart';
import 'constants/constants.dart';
import 'constants/size_config.dart';
import 'core/logic_helper/localization_manager/language_manager.dart';
import 'core/logic_helper/navigation_manager/navigation_manager.dart';

void main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  await EasyLocalization.ensureInitialized();

  await injectDependencies(Apis.baseApiMobileUrl);
  final localLanguage = await LanguageManager.getLanguage();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  runApp(
    EasyLocalization(
      saveLocale: true,
      path: AppConstant.translationsPath,
      startLocale: localLanguage,
      fallbackLocale: LanguageManager.localArabic,
      supportedLocales: LanguageManager.supportedLocalization,
      child: const RequestsInspector(
        enabled: false,
        hideInspectorBanner: true,
        child: MyApp(),
      ),
    ),
  );

  FlutterNativeSplash.remove();
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return MultiBlocProvider(
      providers: kBlocProviders,
      child: MaterialApp(
        home: const SplashScreen(),
        title: AppConstant.appName,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        debugShowCheckedModeBanner: false,
        localizationsDelegates: context.localizationDelegates,
        supportedLocales: context.supportedLocales,
        locale: context.locale,
        navigatorKey: NavigationManager.navigatorKey,
      ),
    );
  }
}
