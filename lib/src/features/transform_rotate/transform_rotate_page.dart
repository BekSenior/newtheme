import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_font_weights.dart';
import '../../core/theme/app_sizes.dart';
import '../../core/theme/app_typography.dart';

/// `Transform.rotate` vidjetini jonli misollar va tushuntirishlar bilan
/// ko'rsatib beruvchi o'quv ekrani.
class TransformRotatePage extends StatefulWidget {
  final VoidCallback onThemeToggle;

  const TransformRotatePage({
    super.key,
    required this.onThemeToggle,
  });

  @override
  State<TransformRotatePage> createState() => _TransformRotatePageState();
}

class _TransformRotatePageState extends State<TransformRotatePage>
    with SingleTickerProviderStateMixin {
  /// Slider uchun gradus qiymati (0° dan 360° gacha).
  double _degrees = 45;

  /// Aylanish markazi (pivot nuqta). Default: markaz.
  Alignment _alignment = Alignment.center;
  String _alignmentName = 'Alignment.center';

  /// Avtomatik aylanish animatsiyasi uchun controller.
  late final AnimationController _controller;
  bool _isAnimating = false;

  /// Gradusni radianga o'tkazish formulasi:
  /// `radian = gradus * (pi / 180)`
  double get _radians => _degrees * (math.pi / 180);

  static const _presetAngles = <double>[0, 45, 90, 180, 270];

  static const _alignments = <({String label, String code, Alignment value})>[
    (label: 'Markaz', code: 'Alignment.center', value: Alignment.center),
    (label: 'Yuqori chap', code: 'Alignment.topLeft', value: Alignment.topLeft),
    (label: 'Yuqori o‘ng', code: 'Alignment.topRight', value: Alignment.topRight),
    (label: 'Pastki chap', code: 'Alignment.bottomLeft', value: Alignment.bottomLeft),
    (label: 'Pastki o‘ng', code: 'Alignment.bottomRight', value: Alignment.bottomRight),
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..addListener(() {
        setState(() {
          _degrees = _controller.value * 360;
        });
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleAnimation() {
    setState(() {
      _isAnimating = !_isAnimating;
      if (_isAnimating) {
        _controller.repeat(min: 0, max: 1);
      } else {
        _controller.stop();
      }
    });
  }

  void _setAngle(double angle) {
    if (_isAnimating) {
      _controller.stop();
      _isAnimating = false;
    }
    setState(() => _degrees = angle);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final textTheme = theme.textTheme;
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Transform.rotate Misoli'),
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
            // 1. Jonli vizual ko'rinish (Preview)
            _buildPreviewCard(theme, textTheme, colorScheme),
            const SizedBox(height: AppSizes.spaceMd),

            // 2. Burchak boshqaruvi (Slider + Tezkor tugmalar + Animatsiya)
            _buildControlsCard(theme, textTheme, colorScheme),
            const SizedBox(height: AppSizes.spaceMd),

            // 3. Aylanish markazi (Alignment) tanlovi
            _buildAlignmentCard(theme, textTheme, colorScheme),
            const SizedBox(height: AppSizes.spaceMd),

            // 4. Hozirgi parametrlarga mos jonli kod namunasi
            _buildLiveCodeCard(theme, textTheme, colorScheme),
            const SizedBox(height: AppSizes.spaceMd),

            // 5. Nazariy tushuntirishlar
            _buildExplanationCard(theme, textTheme, colorScheme),
          ],
        ),
      ),
    );
  }

  Widget _buildPreviewCard(
    ThemeData theme,
    TextTheme textTheme,
    ColorScheme colorScheme,
  ) {
    return Container(
      height: AppSizes.demoAreaHeight,
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(AppSizes.radiusLg),
        border: Border.all(
          color: colorScheme.outline.withValues(alpha: 0.3),
          width: AppSizes.borderWidth,
        ),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Asl holatdagi (0°) soya kontur — solishtirish uchun
          Container(
            width: AppSizes.demoBox,
            height: AppSizes.demoBox,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppSizes.radiusMd),
              border: Border.all(
                color: colorScheme.outline.withValues(alpha: 0.5),
                width: AppSizes.borderWidth,
              ),
            ),
          ),

          // Asosiy Transform.rotate misoli
          Transform.scale(
            scale: _radians, // Radianlarda beriladi!
            alignment: _alignment, // Qaysi nuqtadan aylanishi
            transformHitTests: true, // Bosish hududi ham birga aylanadi
            child: Container(
              width: AppSizes.demoBox,
              height: AppSizes.demoBox,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.blue, AppColors.purple],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(AppSizes.radiusMd),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.blue.withValues(alpha: 0.35),
                    blurRadius: AppSizes.spaceMd,
                    offset: const Offset(0, AppSizes.spaceXs),
                  ),
                ],
              ),
              child: Stack(
                children: [
                  Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.navigation_rounded,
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
                  // Tanlangan alignment nuqtasini qizil nuqta bilan ko'rsatish
                  Align(
                    alignment: _alignment,
                    child: Container(
                      width: AppSizes.pivotDot,
                      height: AppSizes.pivotDot,
                      margin: const EdgeInsets.all(AppSizes.spaceXxs),
                      decoration: const BoxDecoration(
                        color: AppColors.red,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Yuqori o'ng burchakda radian qiymati
          Positioned(
            top: AppSizes.spaceSm,
            right: AppSizes.spaceSm,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSizes.spaceSm,
                vertical: AppSizes.spaceXxs,
              ),
              decoration: BoxDecoration(
                color: colorScheme.surface.withValues(alpha: 0.9),
                borderRadius: BorderRadius.circular(AppSizes.radiusFull),
              ),
              child: Text(
                '${_radians.toStringAsFixed(2)} rad',
                style: textTheme.bodySmall?.copyWith(
                  color: colorScheme.primary,
                  fontWeight: AppFontWeights.semiBold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControlsCard(
    ThemeData theme,
    TextTheme textTheme,
    ColorScheme colorScheme,
  ) {
    return Container(
      padding: const EdgeInsets.all(AppSizes.spaceMd),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(AppSizes.radiusLg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Burchak (angle)',
                style: textTheme.titleMedium,
              ),
              Text(
                '${_degrees.toStringAsFixed(0)}° = ${_radians.toStringAsFixed(2)} rad',
                style: textTheme.bodySmall?.copyWith(
                  color: colorScheme.primary,
                  fontWeight: AppFontWeights.semiBold,
                ),
              ),
            ],
          ),
          Slider(
            value: _degrees.clamp(0, 360),
            min: 0,
            max: 360,
            activeColor: AppColors.blue,
            onChanged: _setAngle,
          ),
          Wrap(
            spacing: AppSizes.spaceXs,
            runSpacing: AppSizes.spaceXs,
            children: [
              for (final angle in _presetAngles)
                ChoiceChip(
                  label: Text('${angle.toInt()}°'),
                  selected: (_degrees - angle).abs() < 1 && !_isAnimating,
                  onSelected: (_) => _setAngle(angle),
                ),
              ActionChip(
                avatar: Icon(
                  _isAnimating ? Icons.pause_rounded : Icons.play_arrow_rounded,
                  size: AppSizes.iconSm,
                ),
                label: Text(_isAnimating ? 'To‘xtatish' : 'Avto aylanish'),
                onPressed: _toggleAnimation,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAlignmentCard(
    ThemeData theme,
    TextTheme textTheme,
    ColorScheme colorScheme,
  ) {
    return Container(
      padding: const EdgeInsets.all(AppSizes.spaceMd),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(AppSizes.radiusLg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Aylanish markazi (alignment)',
            style: textTheme.titleMedium,
          ),
          const SizedBox(height: AppSizes.spaceXxs),
          Text(
            'Qizil nuqta — vidjet qaysi nuqta atrofida aylanayotganini ko‘rsatadi.',
            style: textTheme.bodySmall,
          ),
          const SizedBox(height: AppSizes.spaceSm),
          Wrap(
            spacing: AppSizes.spaceXs,
            runSpacing: AppSizes.spaceXs,
            children: [
              for (final item in _alignments)
                ChoiceChip(
                  label: Text(item.label),
                  selected: _alignment == item.value,
                  onSelected: (_) {
                    setState(() {
                      _alignment = item.value;
                      _alignmentName = item.code;
                    });
                  },
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLiveCodeCard(
    ThemeData theme,
    TextTheme textTheme,
    ColorScheme colorScheme,
  ) {
    final code = '''Transform.rotate(
  angle: ${_degrees.toStringAsFixed(0)} * (math.pi / 180), // ${_radians.toStringAsFixed(2)} rad
  alignment: $_alignmentName,
  child: Container(...),
)''';

    return Container(
      padding: const EdgeInsets.all(AppSizes.spaceMd),
      decoration: BoxDecoration(
        color: AppColors.dark,
        borderRadius: BorderRadius.circular(AppSizes.radiusLg),
        border: Border.all(
          color: AppColors.blue.withValues(alpha: 0.4),
          width: AppSizes.borderWidth,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.code_rounded,
                color: AppColors.blue,
                size: AppSizes.iconSm,
              ),
              const SizedBox(width: AppSizes.spaceXs),
              Text(
                'Jonli Kod',
                style: textTheme.labelLarge?.copyWith(color: AppColors.white),
              ),
            ],
          ),
          const SizedBox(height: AppSizes.spaceXs),
          Text(
            code,
            style: AppTypography.codeStyle(AppColors.light),
          ),
        ],
      ),
    );
  }

  Widget _buildExplanationCard(
    ThemeData theme,
    TextTheme textTheme,
    ColorScheme colorScheme,
  ) {
    return Container(
      padding: const EdgeInsets.all(AppSizes.spaceMd),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(AppSizes.radiusLg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Transform.rotate qanday ishlaydi?',
            style: textTheme.titleMedium,
          ),
          const SizedBox(height: AppSizes.spaceSm),
          _ExplanationRow(
            title: '1. angle (majburiy)',
            description:
                'Gradus emas, radian qabul qiladi. Gradusni radianga o‘tkazish uchun: gradus * (pi / 180). Masalan, 90° = pi / 2, 180° = pi, 360° = 2 * pi.',
            accentColor: AppColors.blue,
            textTheme: textTheme,
          ),
          const SizedBox(height: AppSizes.spaceSm),
          _ExplanationRow(
            title: '2. alignment',
            description:
                'Aylanish o‘qini belgilaydi. Standart holatda Alignment.center. Agar Alignment.topLeft bersangiz, vidjet yuqori chap burchak atrofida aylanadi.',
            accentColor: AppColors.purple,
            textTheme: textTheme,
          ),
          const SizedBox(height: AppSizes.spaceSm),
          _ExplanationRow(
            title: '3. origin va transformHitTests',
            description:
                'origin — alignment nuqtasidan qo‘shimcha piksel siljishi (Offset). transformHitTests: true bo‘lsa, aylangan vidjetning bosilish (tap) joyi ham birga aylanadi.',
            accentColor: AppColors.green,
            textTheme: textTheme,
          ),
          const SizedBox(height: AppSizes.spaceSm),
          _ExplanationRow(
            title: '4. Layoutga ta’sir qilmaydi',
            description:
                'Transform.rotate faqat chizish (paint) bosqichida aylantiradi — atrofidagi boshqa vidjetlarning joylashuvini (layout) surib yubormaydi.',
            accentColor: AppColors.yellow,
            textTheme: textTheme,
          ),
        ],
      ),
    );
  }
}

class _ExplanationRow extends StatelessWidget {
  final String title;
  final String description;
  final Color accentColor;
  final TextTheme textTheme;

  const _ExplanationRow({
    required this.title,
    required this.description,
    required this.accentColor,
    required this.textTheme,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: AppSizes.spaceXxs,
          height: AppSizes.spaceXl,
          margin: const EdgeInsets.only(top: AppSizes.spaceXxs),
          decoration: BoxDecoration(
            color: accentColor,
            borderRadius: BorderRadius.circular(AppSizes.radiusXs),
          ),
        ),
        const SizedBox(width: AppSizes.spaceSm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: textTheme.labelLarge,
              ),
              const SizedBox(height: AppSizes.spaceXxs),
              Text(
                description,
                style: textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
