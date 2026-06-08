import 'dart:math';
import 'dart:ui';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:auto_route/auto_route.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../../core/widgets/primary_scaffold.dart';
import '../../../../core/widgets/primary_textfield.dart';
import '../../../../core/utils/enums/form_validator.dart';
import '../providers/auth_notifier.dart';
import '../providers/auth_state.dart';
import '../widgets/build_badge.dart';

@RoutePage()
class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _obscurePassword = true;

  void _onLoginPressed() {
    if (_formKey.currentState!.validate()) {
      ref.read(authProvider.notifier).login();
    }
  }

  @override
  Widget build(BuildContext context) {
    // listener
    ref.listen(authProvider.select((value) => value.user), (previous, next) {
      if (previous != next && !next.isLoading) {
        next.whenOrNull(
          data: (data) {
            if (data != null) {
              context.showSuccess('Welcome back, ${data.name}!');
              context.router.replace(const ControllerRoute());
            }
          },
          error: (error, stackTrace) {
            context.showError('$error');
          },
        );
      }
    });

    final isDark = context.isDarkMode;
    final theme = context.theme;
    final colorScheme = theme.colorScheme;
    final cardTheme = theme.cardTheme;
    final cardShape = cardTheme.shape as RoundedRectangleBorder;

    return PrimaryScaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Glassmorphism Card
                ClipRRect(
                  borderRadius: cardShape.borderRadius,
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 12.0, sigmaY: 12.0),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 28,
                        vertical: 40,
                      ),
                      decoration: BoxDecoration(
                        color: cardTheme.color,
                        borderRadius: cardShape.borderRadius,
                        border: Border.fromBorderSide(cardShape.side),
                      ),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Logo
                            Image.asset(
                              'assets/images/sd_logo_img.png',
                              height: 80,
                              fit: BoxFit.contain,
                              color: isDark ? theme.iconTheme.color : null,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'STUDIO DHAKA',
                              style: context.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w900,
                                letterSpacing: 2.5,
                                color: isDark
                                    ? colorScheme.secondary
                                    : colorScheme.primary,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                FaIcon(
                                  FontAwesomeIcons.shieldHalved,
                                  size: 10,
                                  color:
                                      (isDark
                                              ? colorScheme.secondary
                                              : colorScheme.primary)
                                          .withValues(alpha: 0.5),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  'SECURE ENTERPRISE PORTAL',
                                  style: context.textTheme.bodyMedium?.copyWith(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 1.2,
                                    color:
                                        (isDark
                                                ? colorScheme.secondary
                                                : colorScheme.primary)
                                            .withValues(alpha: 0.5),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 40),
                            Consumer(
                              builder: (context, ref, child) {
                                final loginInfo = ref.watch(
                                  authProvider.select(
                                    (value) => value.loginEntity,
                                  ),
                                );

                                return Column(
                                  children: [
                                    PrimaryTextField(
                                      hint: 'Username',
                                      initialValue: loginInfo.username,
                                      onChanged: (val) {
                                        ref
                                            .read(authProvider.notifier)
                                            .setLoginEntity(username: val);
                                      },
                                      leading: const Padding(
                                        padding: EdgeInsets.all(14.0),
                                        child: FaIcon(
                                          FontAwesomeIcons.user,
                                          size: 18,
                                        ),
                                      ),
                                      validator: (val) => Validator.empty(
                                        val,
                                        message: 'Username required',
                                      ),
                                    ),
                                    const SizedBox(height: 16),

                                    PrimaryTextField(
                                      obscureText: _obscurePassword,
                                      hint: 'Password',
                                      initialValue: loginInfo.password,
                                      onChanged: (val) {
                                        ref
                                            .read(authProvider.notifier)
                                            .setLoginEntity(password: val);
                                      },
                                      leading: const Padding(
                                        padding: EdgeInsets.all(14.0),
                                        child: FaIcon(
                                          FontAwesomeIcons.lock,
                                          size: 18,
                                        ),
                                      ),
                                      trailing: IconButton(
                                        onPressed: () {
                                          setState(() {
                                            _obscurePassword =
                                                !_obscurePassword;
                                          });
                                        },
                                        icon: FaIcon(
                                          _obscurePassword
                                              ? FontAwesomeIcons.eyeSlash
                                              : FontAwesomeIcons.eye,
                                          size: 16,
                                          color: colorScheme.onSurface
                                              .withValues(alpha: 0.5),
                                        ),
                                      ),
                                      validator: (val) => Validator.empty(
                                        val,
                                        message: 'Password required',
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                            const SizedBox(height: 24),
                            Consumer(
                              builder: (context, ref, child) {
                                final userInfo = ref.watch(
                                  authProvider.select((value) => value.user),
                                );

                                return PrimaryButton(
                                  text: 'Sign In',
                                  onPressed: _onLoginPressed,
                                  isLoading: userInfo.isLoading,
                                  icon: FontAwesomeIcons.arrowRight,
                                );
                              },
                            ),
                            const SizedBox(height: 40),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                FaIcon(
                                  FontAwesomeIcons.cubes,
                                  size: 12,
                                  color: colorScheme.tertiary,
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  'PROJECT MANAGEMENT PLATFORM',
                                  style: TextStyle(
                                    fontSize: 9,
                                    fontWeight: FontWeight.w800,
                                    color: colorScheme.tertiary,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Text.rich(
                              TextSpan(
                                text: 'Need help? ',
                                style: context.textTheme.bodyMedium?.copyWith(
                                  fontSize: 13,
                                ),
                                children: [
                                  TextSpan(
                                    text: 'Contact Support',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: isDark
                                          ? colorScheme.secondary
                                          : colorScheme.primary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                // Demo Credentials
                if (kDebugMode)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: colorScheme.tertiary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Demo Credentials: ',
                          style: context.textTheme.bodyMedium?.copyWith(
                            fontSize: 11,
                            color: colorScheme.onSurface.withValues(alpha: 0.6),
                          ),
                        ),
                        const BuildBadge(text: 'test'),
                        Text(
                          ' / ',
                          style: TextStyle(
                            color: colorScheme.onSurface.withValues(alpha: 0.3),
                          ),
                        ),
                        const BuildBadge(text: 'test'),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
