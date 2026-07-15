import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../core/constants/colors.dart';
import '../../core/constants/sizes.dart';
import '../../core/navigation/routes.gr.dart';
import '../../core/theme/typography.dart';
import '../../gen/assets.gen.dart';

@RoutePage()
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children:
              [
                    Assets.images.onboarding.image(),
                    Text("Start Cooking", style: AppTypography.titleLarge),
                    SizedBox(height: AppSizes.md),
                    Text(
                      "Let's Join our community\n to cook better food",
                      textAlign: .center,
                      style: AppTypography.bodyMedium.copyWith(
                        color: AppColors.secondaryText,
                      ),
                    ),
                    const Spacer(),
                    Padding(
                      padding: .symmetric(horizontal: AppSizes.lg),
                      child: ElevatedButton(
                        onPressed: () {
                          context.router.replace(const LoginRoute());
                        },
                        child: const Text('Get Started'),
                      ),
                    ),
                  ]
                  .animate(interval: 200.ms)
                  .fadeIn(duration: 400.ms)
                  .scaleXY(begin: 0.5, end: 1.0, curve: Curves.easeOutBack),
        ),
      ),
    );
  }
}
