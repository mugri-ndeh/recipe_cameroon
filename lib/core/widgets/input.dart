import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_svg/svg.dart';

import '../../gen/assets.gen.dart';
import '../../gen/fonts.gen.dart';
import '../constants/colors.dart';
import '../constants/sizes.dart';

class Input extends StatefulWidget {
  const Input({
    super.key,
    this.prefixIcon,
    this.suffixIcon,
    required this.hint,
    this.isPassword = false,
    this.initialValue,
    this.controller,
    this.inputType,
  });
  final String? prefixIcon;
  final String? suffixIcon;
  final String hint;
  final bool isPassword;
  final String? initialValue;
  final TextEditingController? controller;
  final TextInputType? inputType;

  @override
  State<Input> createState() => _InputState();
}

class _InputState extends State<Input> {
  bool _obscurePassord = false;
  @override
  void initState() {
    _obscurePassord = widget.isPassword;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: .infinity,
      height: 56.h,
      decoration: BoxDecoration(
        border: .all(color: AppColors.secondaryText),
        borderRadius: .circular(AppSizes.xl),
      ),
      padding: .symmetric(horizontal: AppSizes.lg),
      child: Row(
        children: [
          Expanded(
            child: TextFormField(
              controller: widget.controller,
              initialValue: widget.initialValue,
              style: const TextStyle(fontFamily: FontFamily.inter),
              obscureText: _obscurePassord,
              decoration: InputDecoration(
                hintText: widget.hint,
                prefixIcon: widget.prefixIcon == null
                    ? null
                    : SvgPicture.asset(widget.prefixIcon!),

                suffixIcon: widget.isPassword
                    ? (_obscurePassord
                          ? InkWell(
                              onTap: () => setState(() {
                                _obscurePassord = !_obscurePassord;
                              }),
                              child: SvgPicture.asset(
                                Assets.icons.eyeOff,
                                colorFilter: const ColorFilter.mode(
                                  AppColors.secondaryText,
                                  .srcIn,
                                ),
                              ),
                            )
                          : InkWell(
                              onTap: () => setState(() {
                                _obscurePassord = !_obscurePassord;
                              }),
                              child: SvgPicture.asset(
                                Assets.icons.eyeShow,
                                colorFilter: const ColorFilter.mode(
                                  AppColors.secondaryText,
                                  .srcIn,
                                ),
                              ),
                            ))
                    : widget.suffixIcon == null
                    ? null
                    : SvgPicture.asset(widget.suffixIcon!),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
