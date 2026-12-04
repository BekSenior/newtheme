import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/routes/app_route_names.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_font_weights.dart';
import '../../core/theme/app_sizes.dart';
import '../../core/theme/app_typography.dart';

class HomePage extends StatefulWidget {
  final VoidCallback onThemeToggle;

  const HomePage({
    super.key,
    required this.onThemeToggle,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _counter = 0;

  /// `Transform.rotate` uchun boshlang'ich burchak (gradusda).
  /// Masalan: 45° -> 45 * (math.pi / 180) ≈ 0.79 radian.
  double _degrees = 45;

  /// Gradusni radianga o'tkazish formulasi.
  /// Chunki `Transform.rotate` vidjeti `angle` parametriga
  /// gradus emas, **radian** qabul qiladi.
  double get _radians => _degrees * (math.pi / 180);

  void _increment() => setState(() => _counter++);

  void _reset() => setState(() => _counter = 0);

  void _rotateBy45() {
    setState(() {
      _degrees = (_degrees + 45) % 360;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final textTheme = theme.textTheme;
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Page'),
        actions: [
          IconButton(
            tooltip: isDark ? 'Yorug‘ rejim' : 'Tungi rejim',
            onPressed: widget.onThemeToggle,
            icon: Icon(
              isDark ? Icons.light_mode : Icons.dark_mode,
              size: AppSizes.iconMd,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSizes.spaceMd),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ── 1. HomePage ichidagi Transform.rotate misoli va tushuntirishi ──
            Container(
              padding: const EdgeInsets.all(AppSizes.spaceMd),
              decoration: BoxDecoration(
                color: theme.cardColor,
                borderRadius: BorderRadius.circular(AppSizes.radiusLg),
              ),
              child: Column(
                children: [
                  Text(
                    'Transform.rotate Misoli',
                    style: textTheme.titleLarge,
                  ),
                  const SizedBox(height: AppSizes.spaceXs),
                  Text(
                    'Transform.rotate vidjetni layoutga ta’sir qilmasdan '
                    'berilgan radian burchak (angle) bo‘yicha aylantiradi.',
                    textAlign: TextAlign.center,
                    style: textTheme.bodySmall,
                  ),
                  const SizedBox(height: AppSizes.spaceLg),

                  // Transform.rotate ishlatilishi:
                  // - `angle`: radianlarda beriladi (gradus * pi / 180)
                  // - `alignment`: qaysi nuqta atrofida aylanishi (default: center)
                  Transform.rotate(
                    angle: _radians,
                    alignment: Alignment.center,
                    child: Container(
                      width: AppSizes.demoBox,
                      height: AppSizes.demoBox,
                      decoration: BoxDecoration(
                        color: AppColors.blue,
                        borderRadius: BorderRadius.circular(AppSizes.radiusMd),
                      ),
                      alignment: Alignment.center,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.refresh_rounded,
                            color: AppColors.white,
                            size: AppSizes.iconLg,
                          ),
                          const SizedBox(height: AppSizes.spaceXxs),
                          Text(
                            '${_degrees.toStringAsFixed(0)}°',
                            style: textTheme.titleMedium?.copyWith(
                              color: AppColors.white,
                              fontWeight: AppFontWeights.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSizes.spaceLg),

                  Text(
                    'angle = ${_degrees.toStringAsFixed(0)}° × (π / 180) = ${_radians.toStringAsFixed(2)} rad',
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.primary,
                      fontWeight: AppFontWeights.semiBold,
                    ),
                  ),
                  Slider(
                    value: _degrees,
                    min: 0,
                    max: 360,
                    activeColor: AppColors.blue,
                    onChanged: (value) => setState(() => _degrees = value),
                  ),

                  // Tushuntirish kod bloki
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(AppSizes.spaceSm),
                    decoration: BoxDecoration(
                      color: AppColors.dark,
                      borderRadius: BorderRadius.circular(AppSizes.radiusMd),
                    ),
                    child: Text(
                      'Transform.rotate(\n'
                      '  angle: ${_degrees.toStringAsFixed(0)} * (math.pi / 180), // ${_radians.toStringAsFixed(2)} rad\n'
                      '  alignment: Alignment.center,\n'
                      '  child: Container(...),\n'
                      ')',
                      style: AppTypography.codeStyle(AppColors.light),
                    ),
                  ),
                  const SizedBox(height: AppSizes.spaceSm),

                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: _rotateBy45,
                          child: const Text('+45° aylantir'),
                        ),
                      ),
                      const SizedBox(width: AppSizes.spaceSm),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => Navigator.pushNamed(
                            context,
                            AppRouteNames.transformRotate,
                          ),
                          child: const Text('Batafsil sahifa'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSizes.spaceMd),

            // ── 2. Counter bo'limi ──
            Container(
              padding: const EdgeInsets.all(AppSizes.spaceMd),
              decoration: BoxDecoration(
                color: theme.cardColor,
                borderRadius: BorderRadius.circular(AppSizes.radiusLg),
              ),
              child: Column(
                children: [
                  Text(
                    'Siz tugmani necha marta bosdingiz:',
                    style: textTheme.bodyLarge,
                  ),
                  const SizedBox(height: AppSizes.spaceSm),
                  Text(
                    '$_counter',
                    style: textTheme.displayLarge?.copyWith(
                      fontWeight: AppFontWeights.bold,
                    ),
                  ),
                  const SizedBox(height: AppSizes.spaceSm),
                  ElevatedButton(
                    onPressed: _reset,
                    child: const Text('Reset'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _increment,
        child: const Icon(Icons.add, size: AppSizes.iconMd),
      ),
    );
  }
}
