import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:pinput/pinput.dart';

import '../../../../core/constants/colors.dart';
import '../../../../core/constants/sizes.dart';
import '../../../../core/navigation/routes.gr.dart';
import '../../../../core/theme/typography.dart';
import '../../../../core/utils/string_extensions.dart';

@RoutePage()
class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key, required this.email});
  final String email;

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  int _startSeconds = 60;
  Timer? _timer;

  void _startTimer() {
    _timer?.cancel();
    setState(() {
      _startSeconds = 60;
    });

    _timer = Timer.periodic(1.seconds, (Timer timer) {
      if (_startSeconds == 0) {
        setState(() {
          timer.cancel();
        });
      } else {
        setState(() {
          _startSeconds--;
        });
      }
    });
  }

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      height: 72.h,
      width: 72.h,
      textStyle: TextStyle(
        fontSize: AppSizes.xl,
        color: AppColors.mainText,
        fontWeight: .w500,
      ),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.secondaryText),
        borderRadius: .circular(AppSizes.lg),
      ),
    );
    final focusedPinTheme = defaultPinTheme.copyWith(
      decoration: BoxDecoration(
        border: .all(color: AppColors.primary),
        borderRadius: .circular(AppSizes.lg),
      ),
    );
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: .symmetric(horizontal: AppSizes.lg),
          child: Column(
            crossAxisAlignment: .center,
            children: [
              SizedBox(height: AppSizes.xl),
              Text('Check your email', style: AppTypography.titleLarge),
              SizedBox(height: AppSizes.sm),
              Text(
                'We sent an email to ${widget.email}',
                style: const TextStyle(color: AppColors.secondaryText),
              ),
              SizedBox(height: AppSizes.xxl),
              Pinput(
                defaultPinTheme: defaultPinTheme,
                focusedPinTheme: focusedPinTheme,
                length: 4,
              ),
              SizedBox(height: AppSizes.xxl),

              RichText(
                text: TextSpan(
                  text: 'Resend code in: ',
                  children: [
                    TextSpan(
                      text: _startSeconds.toMMSS(),
                      style: const TextStyle(
                        color: AppColors.primary,
                        fontWeight: .bold,
                      ),
                    ),
                  ],
                  style: const TextStyle(color: AppColors.darkText),
                ),
              ),
              SizedBox(height: AppSizes.lg),

              ElevatedButton(
                onPressed: () {
                  context.router.push(const ResetPasswordRoute());
                },
                child: const Text('verify'),
              ),
              SizedBox(height: AppSizes.md),
              OutlinedButton(
                onPressed: () {
                  if (_startSeconds == 0) {
                    _startTimer();
                  }
                },
                child: const Text('Send Again'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
