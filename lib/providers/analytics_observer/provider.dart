import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:fullhan/providers/analytics/provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'provider.g.dart';

@Riverpod(keepAlive: true)
FirebaseAnalyticsObserver firebaseAnalyticsObserver(Ref ref) =>
    FirebaseAnalyticsObserver(
      analytics: ref.watch(firebaseAnalyticsProvider),
    );
