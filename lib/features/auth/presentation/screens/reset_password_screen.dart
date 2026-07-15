import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants/colors.dart';
import '../../../../core/constants/sizes.dart';
import '../../../../core/navigation/routes.gr.dart';
import '../../../../core/theme/typography.dart';
import '../../../../core/widgets/input.dart';
import '../../../../gen/assets.gen.dart';

@RoutePage()
class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Padding(
          padding: .symmetric(horizontal: AppSizes.lg),
          child: Column(
            crossAxisAlignment: .center,
            children: [
              SizedBox(height: AppSizes.xl),
              Text("Reset Password", style: AppTypography.titleLarge),
              SizedBox(height: AppSizes.sm),
              const Text(
                'Please Enter your new password',
                style: TextStyle(color: AppColors.secondaryText),
              ),

              SizedBox(height: AppSizes.xl),
              Input(
                hint: 'New Password',
                prefixIcon: Assets.icons.lock,
                isPassword: true,
              ),
              SizedBox(height: AppSizes.lg),
              Input(
                hint: 'Confirm Password',
                prefixIcon: Assets.icons.lock,
                isPassword: true,
              ),

              const Spacer(),
              ElevatedButton(
                onPressed: () {
                  context.router.replaceAll([const LoginRoute()]);
                },
                child: const Text('Confirm Reset'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
