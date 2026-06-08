import 'package:flutter/material.dart';
import '../extensions/context_extensions.dart';
import '../theme/app_colors.dart';

class PrimaryTextField extends StatelessWidget {
  const PrimaryTextField({
    super.key,
    this.controller,
    this.initialValue,
    this.hint,
    this.leading,
    this.trailing,
    this.validator,
    this.obscureText = false,
    this.keyboardType,
    this.textInputAction,
    this.onChanged,
  });

  final TextEditingController? controller;
  final String? initialValue;
  final String? hint;
  final Widget? leading;
  final Widget? trailing;
  final String? Function(String?)? validator;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final void Function(String)? onChanged;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;

    return Container(
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(12)),
        color: Colors.transparent,
        boxShadow: [
          BoxShadow(
            color: isDark
                ? AppColors.tertiaryDark.withValues(alpha: 0.1)
                : AppColors.tertiaryLight.withValues(alpha: 0.1),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextFormField(
        controller: controller,
        initialValue: initialValue,
        obscureText: obscureText,
        keyboardType: keyboardType,
        textInputAction: textInputAction,
        onChanged: onChanged,
        validator: validator,
        decoration: InputDecoration(
          prefixIcon: leading,
          suffixIcon: trailing,
          hintText: hint,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 15,
          ),
        ),
        autovalidateMode: AutovalidateMode.onUserInteraction,
        cursorOpacityAnimates: true,
      ),
    );
  }
}
