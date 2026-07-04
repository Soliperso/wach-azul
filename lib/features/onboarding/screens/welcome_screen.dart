import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/fenni_mascot.dart';

/// First screen a new family sees: Fenni says hello in both languages and
/// promises play, not homework. One button, no reading required for the kid.
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.xl),
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: AppSpacing.contentMaxWidth,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const FenniMascot(size: 160, mood: FenniMood.cheering)
                      .animate()
                      .fade(duration: 400.ms)
                      .slideY(begin: 0.12, curve: Curves.easeOut),
                  const SizedBox(height: AppSpacing.xxl),
                  Text(
                    'WACH & AZUL',
                    style: AppTypography.label,
                    textAlign: TextAlign.center,
                  )
                      .animate(delay: 120.ms)
                      .fade(duration: 400.ms)
                      .slideY(begin: 0.2, curve: Curves.easeOut),
                  const SizedBox(height: AppSpacing.m),
                  Text.rich(
                    const TextSpan(
                      children: [
                        TextSpan(
                          text: 'Azul! ',
                          style: TextStyle(color: AppColors.teal),
                        ),
                        TextSpan(
                          text: 'Salam!',
                          style: TextStyle(color: AppColors.terracotta),
                        ),
                      ],
                    ),
                    style: AppTypography.display,
                    textAlign: TextAlign.center,
                  )
                      .animate(delay: 200.ms)
                      .fade(duration: 400.ms)
                      .slideY(begin: 0.2, curve: Curves.easeOut),
                  const SizedBox(height: AppSpacing.l),
                  Text(
                    'Learn the words of home — through play',
                    style: AppTypography.bodySoft,
                    textAlign: TextAlign.center,
                  )
                      .animate(delay: 280.ms)
                      .fade(duration: 400.ms)
                      .slideY(begin: 0.2, curve: Curves.easeOut),
                  const SizedBox(height: AppSpacing.xxl),
                  SizedBox(
                    width: double.infinity,
                    height: AppSpacing.kidTapTarget,
                    child: ElevatedButton(
                      onPressed: () => context.go(AppRoutes.languagePick),
                      child: const Text("Let's go!"),
                    ),
                  )
                      .animate(delay: 360.ms)
                      .fade(duration: 400.ms)
                      .slideY(begin: 0.2, curve: Curves.easeOut),
                  const SizedBox(height: AppSpacing.l),
                  Text(
                    'Grown-up + kid, together',
                    style: AppTypography.caption,
                    textAlign: TextAlign.center,
                  ).animate(delay: 440.ms).fade(duration: 400.ms),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
