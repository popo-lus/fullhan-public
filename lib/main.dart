import 'dart:developer';
import 'package:background_fetch/background_fetch.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:fullhan/features/background/feature.dart';
import 'package:fullhan/features/watch_os_connectivity/feature.dart';
import 'package:fullhan/firebase_options.dart';
import 'package:fullhan/providers/analytics_observer/provider.dart';
import 'package:fullhan/providers/shared_prefs/provider.dart';
import 'package:fullhan/router/router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final sharedPreferences = await SharedPreferences.getInstance();

  await initPlatformState();
  await BackgroundFetch.registerHeadlessTask(backgroundFetchHeadlessTask);
  log('バックグラウンドサービスを初期化しました');

  await FlutterLocalNotificationsPlugin().initialize(
    const InitializationSettings(
      android: AndroidInitializationSettings('ic_stat'),
      iOS: DarwinInitializationSettings(),
      macOS: DarwinInitializationSettings(),
    ),
  );

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  tz.initializeTimeZones();
  tz.setLocalLocation(tz.getLocation('Asia/Tokyo'));

  final scope = ProviderScope(
    overrides: [sharedPreferencesProvider.overrideWithValue(sharedPreferences)],
    child: const MyApp(),
  );

  runApp(scope);
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  static const Color _seedColor = Color(0x00364c97);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appRouter = ref.watch(appRouterProvider);
    final analyticsObserver = ref.watch(firebaseAnalyticsObserverProvider);
    ref.watch(watchOsConnectivityFeatureProvider);

    return MaterialApp.router(
      title: 'フル阪',
      theme: ThemeData(
        brightness: Brightness.light,
        colorSchemeSeed: _seedColor,
        useMaterial3: true,
        fontFamily: 'M PLUS 1p',
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        colorSchemeSeed: _seedColor,
        useMaterial3: true,
        fontFamily: 'M PLUS 1p',
      ),
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      routerConfig: appRouter.config(
        navigatorObservers: () => [analyticsObserver],
      ),
    );
  }
}
