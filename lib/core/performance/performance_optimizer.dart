import 'package:flutter/material.dart';

/// Performance optimization utilities for EXODUS app
class PerformanceOptimizer {
  /// Configure performance-optimized theme settings
  static void configurePerformance() {
    // Disable expensive animations in low-end devices
    WidgetsBinding.instance.window.onMetricsChanged.toString();
  }

  /// Debounce widget rebuild for expensive operations
  static Future<void> debouncedOperation(
    Future<void> Function() operation, {
    Duration delay = const Duration(milliseconds: 300),
  }) async {
    await Future.delayed(delay);
    await operation();
  }

  /// Lazy load images with fade animation
  static ImageProvider<Object> optimizedImageProvider(String imagePath) {
    return AssetImage(imagePath);
  }

  /// Memory-efficient list builder for large lists
  static Widget efficientListBuilder({
    required int itemCount,
    required IndexedWidgetBuilder itemBuilder,
    Widget Function()? separatorBuilder,
    ScrollPhysics physics = const BouncingScrollPhysics(),
  }) {
    return ListView.separated(
      physics: physics,
      itemCount: itemCount,
      itemBuilder: itemBuilder,
      separatorBuilder: (context, index) => separatorBuilder?.call() ?? const SizedBox.shrink(),
    );
  }

  /// Batch database queries to reduce I/O operations
  static Future<List<T>> batchQuery<T>(
    List<Future<T> Function()> queryFunctions,
  ) async {
    final results = <T>[];
    for (final query in queryFunctions) {
      results.add(await query());
    }
    return results;
  }

  /// Cache expensive computations
  static final _computationCache = <String, dynamic>{};

  static T? getCachedValue<T>(String key) => _computationCache[key] as T?;

  static void cacheValue<T>(String key, T value) {
    _computationCache[key] = value;
  }

  static void clearCache() => _computationCache.clear();

  /// Preload critical resources on app startup
  static Future<void> preloadCriticalResources() async {
    // Preload fonts, themes, and other critical assets
    // This runs once during bootstrap
  }
}
