import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app.dart';
import 'core/supabase/supabase_initializer.dart';

Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Run-time error handler
  FlutterError.onError = (details) {
    FlutterError.presentError(details);
  };

  // Apply system UI and orientation once (avoids repeating on rebuilds)
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
    systemNavigationBarColor: Color(0xFFF6F6F8),
    systemNavigationBarIconBrightness: Brightness.dark,
  ));

  // Constrain image cache to reasonable sizes for mobile
  // Optimize image cache for mobile: lower memory footprint
  imageCache.maximumSize = 50; // number of images
  imageCache.maximumSizeBytes = 50 << 20; // ~50MB
  
  // Clear image cache periodically to prevent memory bloat
  Future<void>.delayed(const Duration(minutes: 30), () {
    imageCache.clear();
    imageCache.clearLiveImages();
  });

  await SupabaseInitializer.initialize();

  runApp(const ProviderScope(child: ExodusApp()));
}
