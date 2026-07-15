import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants/colors.dart';
import '../../../../core/constants/sizes.dart';
import '../../../../core/navigation/routes.gr.dart';
import '../../../../core/theme/typography.dart';
import '../../../../core/widgets/input.dart';
import '../../../../gen/assets.gen.dart';

@RoutePage()
class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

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
              Text("Forgot Password?", style: AppTypography.titleLarge),
              SizedBox(height: AppSizes.sm),
              const Text(
                'Please Enter your email to reset ypur password',
                style: TextStyle(color: AppColors.secondaryText),
              ),

              SizedBox(height: AppSizes.xl),
              Input(hint: 'Email', prefixIcon: Assets.icons.message),
              SizedBox(height: AppSizes.lg),

              const Spacer(),
              Hero(
                tag: 'login',
                child: ElevatedButton(
                  onPressed: () {
                    context.router.push(
                      OtpRoute(email: 'frunwindeh@gmail.com'),
                    );
                  },
                  child: const Text('Reset Password'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
