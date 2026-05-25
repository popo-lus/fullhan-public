import 'package:flutter_watch_os_connectivity/flutter_watch_os_connectivity.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'provider.g.dart';

@Riverpod(keepAlive: true)
FlutterWatchOsConnectivity flutterWatchOsConnectivity(Ref ref) =>
    FlutterWatchOsConnectivity();
