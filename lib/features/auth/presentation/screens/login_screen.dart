import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/colors.dart';
import '../../../../core/constants/sizes.dart';
import '../../../../core/navigation/routes.gr.dart';
import '../../../../core/theme/typography.dart';
import '../../../../core/widgets/input.dart';
import '../../../../gen/assets.gen.dart';

@RoutePage()
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: .symmetric(horizontal: AppSizes.lg),
          child: Column(
            crossAxisAlignment: .center,
            children: [
              SizedBox(height: AppSizes.xl),
              Text("Welcome Back", style: AppTypography.titleLarge),
              SizedBox(height: AppSizes.sm),
              const Text(
                'Please Enter your account Details',
                style: TextStyle(color: AppColors.secondaryText),
              ),

              SizedBox(height: AppSizes.xl),
              Input(hint: 'Email', prefixIcon: Assets.icons.message),
              SizedBox(height: AppSizes.lg),
              Input(
                hint: 'Password',
                prefixIcon: Assets.icons.lock,
                isPassword: true,
              ),
              Align(
                alignment: .centerRight,
                child: TextButton(
                  onPressed: () {
                    context.router.push(const ForgotPasswordRoute());
                  },
                  child: const Text(
                    'Forgot password?',
                    style: TextStyle(color: AppColors.primary),
                  ),
                ),
              ),
              const Spacer(),
              Hero(
                tag: 'login',
                child: ElevatedButton(
                  onPressed: () {},
                  child: const Text('Login'),
                ),
              ),
              SizedBox(height: AppSizes.lg),
              const Text(
                'Or continue with',
                style: TextStyle(color: AppColors.secondaryText),
              ),
              SizedBox(height: AppSizes.lg),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.googleButton,
                ),
                onPressed: () {},
                child: Row(
                  mainAxisAlignment: .center,
                  spacing: 4.w,
                  children: [
                    SvgPicture.asset(Assets.icons.google),
                    const Text('Google'),
                  ],
                ),
              ),
              SizedBox(height: AppSizes.lg),
              InkWell(
                onTap: () => context.router.navigate(const RegistrationRoute()),
                child: RichText(
                  text: const TextSpan(
                    text: "Don't have any account? ",
                    children: [
                      TextSpan(
                        text: 'Sign Up',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontWeight: .bold,
                        ),
                      ),
                    ],
                    style: TextStyle(color: AppColors.darkText),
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
