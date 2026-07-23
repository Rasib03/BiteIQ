import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../app/app_assets.dart';
import '../../../app/app_colors.dart';
import '../../../app/app_dimensions.dart';
import '../../../app/app_strings.dart';
import '../../../app/app_text_styles.dart';
import '../../../app/route_names.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  late final Animation<double> _logoScale;
  late final Animation<double> _logoFade;

late final Animation<double> _iconSlide;
  late final Animation<double> _iconFade;

late final Animation<double> _textFade;

late final Animation<double> _taglineSlide;

  @override
  void initState() {
    super.initState();

    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );

_logoScale = Tween<double>(begin: 0.55, end: 1.0).animate(
      CurvedAnimation(
        parent: _ctrl,
        curve: const Interval(0.0, 0.55, curve: Curves.elasticOut),
      ),
    );
    _logoFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _ctrl,
        curve: const Interval(0.0, 0.35, curve: Curves.easeIn),
      ),
    );

_iconSlide = Tween<double>(begin: 30.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _ctrl,
        curve: const Interval(0.35, 0.70, curve: Curves.easeOut),
      ),
    );
    _iconFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _ctrl,
        curve: const Interval(0.35, 0.65, curve: Curves.easeIn),
      ),
    );

_textFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _ctrl,
        curve: const Interval(0.55, 0.85, curve: Curves.easeIn),
      ),
    );
    _taglineSlide = Tween<double>(begin: 16.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _ctrl,
        curve: const Interval(0.60, 0.90, curve: Curves.easeOut),
      ),
    );

_ctrl.forward().whenComplete(_navigate);
  }

  Future<void> _navigate() async {

    await Future.delayed(const Duration(milliseconds: 500));
    if (!mounted) return;
    final user = FirebaseAuth.instance.currentUser;
    Navigator.of(
      context,
    ).pushReplacementNamed(user != null ? Routes.home : Routes.signIn);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.primary,
              AppColors.primaryDark,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [

              Positioned(
                top: -60,
                right: -60,
                child: _Circle(size: 220, opacity: 0.08),
              ),
              Positioned(
                bottom: -80,
                left: -80,
                child: _Circle(size: 300, opacity: 0.06),
              ),
              Positioned(
                top: 120,
                left: -40,
                child: _Circle(size: 140, opacity: 0.05),
              ),

Center(
                child: AnimatedBuilder(
                  animation: _ctrl,
                  builder: (_, __) => Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [

                      FadeTransition(
                        opacity: _logoFade,
                        child: ScaleTransition(
                          scale: _logoScale,
                          child: _LogoBadge(),
                        ),
                      ),

                      const SizedBox(height: AppDimensions.spaceLG),

FadeTransition(
                        opacity: _textFade,
                        child: Text(
                          AppStrings.appName,
                          style: AppTextStyles.displayMedium(
                            color: AppColors.white,
                          ),
                        ),
                      ),

                      const SizedBox(height: AppDimensions.spaceSM),

FadeTransition(
                        opacity: _textFade,
                        child: Transform.translate(
                          offset: Offset(0, _taglineSlide.value),
                          child: Text(
                            'Track smart. Eat well.',
                            style: AppTextStyles.bodyMedium(
                              color: AppColors.white.withValues(alpha: 0.80),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: AppDimensions.spaceXXXL),

Transform.translate(
                        offset: Offset(0, _iconSlide.value),
                        child: FadeTransition(
                          opacity: _iconFade,
                          child: _CalorieChip(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

Positioned(
                bottom: AppDimensions.spaceXL,
                left: 0,
                right: 0,
                child: AnimatedBuilder(
                  animation: _textFade,
                  builder: (_, __) => FadeTransition(
                    opacity: _textFade,
                    child: Text(
                      'Powered by AI Nutrition',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.caption(
                        color: AppColors.white.withValues(alpha: 0.55),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LogoBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 110,
      height: 110,
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.18),
        shape: BoxShape.circle,
        border: Border.all(
          color: AppColors.white.withValues(alpha: 0.30),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.15),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      padding: const EdgeInsets.all(AppDimensions.paddingLG),
      child: SvgPicture.asset(AppAssets.logo),
    );
  }
}

class _CalorieChip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.spaceXL,
        vertical: AppDimensions.spaceMD,
      ),
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
        border: Border.all(
          color: AppColors.white.withValues(alpha: 0.25),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            AppAssets.calorieIcon,
            width: AppDimensions.iconLG,
            height: AppDimensions.iconLG,
            color: AppColors.white,
          ),
          const SizedBox(width: AppDimensions.spaceSM),
          Text(
            'Calorie Tracking',
            style: AppTextStyles.labelMedium(color: AppColors.white),
          ),
        ],
      ),
    );
  }
}

class _Circle extends StatelessWidget {
  const _Circle({required this.size, required this.opacity});
  final double size;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.white.withValues(alpha: opacity),
      ),
    );
  }
}
