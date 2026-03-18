import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mesook_mobile/providers/auth_provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit(bool isRegister) async {
    final provider = context.read<AuthProvider>();
    if (!_formKey.currentState!.validate()) return;

    try {
      if (isRegister) {
        // Using email for registration logic as it was in the original code
        await provider.register(
          email: _emailController.text.trim(),
          password: _passwordController.text.trim(),
        );
      } else {
        // Using email for sign-in logic as it was in the original code
        await provider.signIn(
          email: _emailController.text.trim(),
          password: _passwordController.text.trim(),
        );
      }
    } catch (_) {
      final message = provider.errorMessage ?? 'พบข้อผิดพลาดในการเข้าสู่ระบบ';
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(message),
            backgroundColor: Colors.red.shade800,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final theme = Theme.of(context);
    const Color backgroundTop = Color(0xFFFFFCFF);
    const Color backgroundBottom = Color(0xFFF4EEFF);
    final Color primaryColor = const Color(0xFF8B5CF6);
    final Color accentColor = const Color(0xFFC4B5FD);
    final Color panelColor = Colors.white.withValues(alpha: 0.90);
    const Color borderColor = Color(0xFFE9DDFD);
    const Color titleColor = Color(0xFF3D2A63);
    const Color bodyColor = Color(0xFF7C6A9E);
    const Color fieldFill = Color(0xFFF9F6FF);

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [backgroundTop, backgroundBottom],
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              top: -80,
              right: -30,
              child: _DecorativeOrb(
                size: 220,
                color: primaryColor.withValues(alpha: 0.12),
              ),
            ),
            Positioned(
              top: 100,
              left: -60,
              child: _DecorativeOrb(
                size: 180,
                color: accentColor.withValues(alpha: 0.32),
              ),
            ),
            Positioned(
              bottom: -90,
              right: 10,
              child: _DecorativeOrb(
                size: 240,
                color: primaryColor.withValues(alpha: 0.10),
              ),
            ),
            SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 32,
                  ),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 440),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(32),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
                        child: Container(
                          padding: const EdgeInsets.all(28),
                          decoration: BoxDecoration(
                            color: panelColor,
                            borderRadius: BorderRadius.circular(32),
                            border: Border.all(color: borderColor),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.10),
                                blurRadius: 40,
                                offset: const Offset(0, 22),
                              ),
                            ],
                          ),
                          child: Form(
                            key: _formKey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Center(
                                  child: _WellnessIllustration(
                                    primaryColor: primaryColor,
                                    accentColor: accentColor,
                                  ),
                                ),
                                const SizedBox(height: 28),
                                Text(
                                  'Welcome to Mesook',
                                  textAlign: TextAlign.center,
                                  style: theme.textTheme.headlineMedium
                                      ?.copyWith(
                                        color: titleColor,
                                        fontWeight: FontWeight.w800,
                                        letterSpacing: -0.8,
                                      ),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  'Wellness for families and communities, with care that feels calm, connected, and easy to access.',
                                  textAlign: TextAlign.center,
                                  style: theme.textTheme.bodyLarge?.copyWith(
                                    color: bodyColor,
                                    height: 1.55,
                                  ),
                                ),
                                const SizedBox(height: 28),
                                _SectionLabel(
                                  label: 'Email',
                                  color: titleColor,
                                ),
                                const SizedBox(height: 10),
                                TextFormField(
                                  controller: _emailController,
                                  keyboardType: TextInputType.emailAddress,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color: titleColor,
                                  ),
                                  decoration: _buildInputDecoration(
                                    label: 'name@example.com',
                                    icon: Icons.alternate_email_rounded,
                                    primaryColor: primaryColor,
                                    fillColor: fieldFill,
                                    borderColor: borderColor,
                                  ),
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'กรุณากรอกอีเมลหรือเบอร์โทรศัพท์';
                                    }
                                    if (!value.contains('@') &&
                                        value.length < 9) {
                                      return 'รูปแบบไม่ถูกต้อง';
                                    }
                                    return null;
                                  },
                                ),
                                const SizedBox(height: 20),
                                _SectionLabel(
                                  label: 'Password',
                                  color: titleColor,
                                ),
                                const SizedBox(height: 10),
                                TextFormField(
                                  controller: _passwordController,
                                  obscureText: _obscurePassword,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                    color: titleColor,
                                  ),
                                  decoration: _buildInputDecoration(
                                    label: 'Enter your password',
                                    icon: Icons.lock_outline_rounded,
                                    primaryColor: primaryColor,
                                    fillColor: fieldFill,
                                    borderColor: borderColor,
                                    suffixIcon: IconButton(
                                      onPressed: () {
                                        setState(() {
                                          _obscurePassword = !_obscurePassword;
                                        });
                                      },
                                      icon: Icon(
                                        _obscurePassword
                                            ? Icons.visibility_outlined
                                            : Icons.visibility_off_outlined,
                                        color: bodyColor,
                                      ),
                                    ),
                                  ),
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'กรุณากรอกรหัสผ่าน';
                                    }
                                    if (value.length < 6) {
                                      return 'รหัสผ่านต้องมีอย่างน้อย 6 ตัวอักษร';
                                    }
                                    return null;
                                  },
                                ),
                                const SizedBox(height: 12),
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: TextButton(
                                    onPressed: () {},
                                    style: TextButton.styleFrom(
                                      foregroundColor: primaryColor,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 4,
                                        vertical: 8,
                                      ),
                                    ),
                                    child: const Text('Forgot password?'),
                                  ),
                                ),
                                const SizedBox(height: 18),
                                if (auth.status == AuthStatus.loading)
                                  const Padding(
                                    padding: EdgeInsets.symmetric(vertical: 18),
                                    child: Center(
                                      child: CircularProgressIndicator(),
                                    ),
                                  )
                                else ...[
                                  SizedBox(
                                    height: 56,
                                    child: ElevatedButton(
                                      onPressed: () => _submit(false),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: primaryColor,
                                        foregroundColor: Colors.white,
                                        elevation: 0,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            18,
                                          ),
                                        ),
                                      ),
                                      child: const Text(
                                        'Sign in',
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Divider(
                                          color: borderColor,
                                          thickness: 1,
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 12,
                                        ),
                                        child: Text(
                                          'or continue with',
                                          style: theme.textTheme.bodySmall
                                              ?.copyWith(
                                                color: bodyColor,
                                                fontWeight: FontWeight.w600,
                                              ),
                                        ),
                                      ),
                                      Expanded(
                                        child: Divider(
                                          color: borderColor,
                                          thickness: 1,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 12),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: _SocialButton(
                                          label: 'Google',
                                          icon: Icons.g_mobiledata_rounded,
                                          onPressed: () {},
                                          titleColor: titleColor,
                                          borderColor: borderColor,
                                          backgroundColor: Colors.white
                                              .withValues(alpha: 0.70),
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: _SocialButton(
                                          label: 'Facebook',
                                          icon: Icons.facebook_rounded,
                                          onPressed: () {},
                                          titleColor: titleColor,
                                          borderColor: borderColor,
                                          backgroundColor: Colors.white
                                              .withValues(alpha: 0.70),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 12),
                                  SizedBox(
                                    height: 56,
                                    child: OutlinedButton(
                                      onPressed: () => _submit(true),
                                      style: OutlinedButton.styleFrom(
                                        foregroundColor: titleColor,
                                        side: BorderSide(color: borderColor),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            18,
                                          ),
                                        ),
                                        backgroundColor: Colors.white
                                            .withValues(alpha: 0.45),
                                      ),
                                      child: const Text(
                                        'Create account',
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                                if (auth.status == AuthStatus.error &&
                                    auth.errorMessage != null)
                                  Padding(
                                    padding: const EdgeInsets.only(top: 16),
                                    child: Container(
                                      padding: const EdgeInsets.all(14),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFFEF2F2),
                                        borderRadius: BorderRadius.circular(16),
                                        border: Border.all(
                                          color: const Color(0xFFFECACA),
                                        ),
                                      ),
                                      child: Text(
                                        auth.errorMessage!,
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          color: Color(0xFFB91C1C),
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ),
                                const SizedBox(height: 22),
                                Text(
                                  'Family wellness, care, and support in one place',
                                  textAlign: TextAlign.center,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: bodyColor,
                                    letterSpacing: 0.2,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _buildInputDecoration({
    required String label,
    required IconData icon,
    required Color primaryColor,
    required Color fillColor,
    required Color borderColor,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      hintText: label,
      hintStyle: TextStyle(
        color: Colors.grey.shade500,
        fontWeight: FontWeight.w400,
      ),
      prefixIcon: Icon(icon, color: primaryColor),
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: fillColor,
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide(color: borderColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide(color: borderColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide(color: primaryColor, width: 1.6),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: Color(0xFFDC2626)),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: Color(0xFFDC2626), width: 1.6),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: TextStyle(
        color: color,
        fontSize: 14,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.2,
      ),
    );
  }
}

class _DecorativeOrb extends StatelessWidget {
  const _DecorativeOrb({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(colors: [color, color.withValues(alpha: 0)]),
        ),
      ),
    );
  }
}

class _SocialButton extends StatelessWidget {
  const _SocialButton({
    required this.label,
    required this.icon,
    required this.onPressed,
    required this.titleColor,
    required this.borderColor,
    required this.backgroundColor,
  });

  final String label;
  final IconData icon;
  final VoidCallback onPressed;
  final Color titleColor;
  final Color borderColor;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      child: OutlinedButton.icon(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: titleColor,
          backgroundColor: backgroundColor,
          side: BorderSide(color: borderColor),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
        icon: Icon(icon, size: 24),
        label: Text(
          label,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}

class _WellnessIllustration extends StatelessWidget {
  const _WellnessIllustration({
    required this.primaryColor,
    required this.accentColor,
  });

  final Color primaryColor;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    final Color cardColor = Colors.white.withValues(alpha: 0.96);

    return SizedBox(
      width: 220,
      height: 160,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: 18,
            child: Container(
              width: 188,
              height: 112,
              decoration: BoxDecoration(
                color: accentColor.withValues(alpha: 0.22),
                borderRadius: BorderRadius.circular(36),
              ),
            ),
          ),
          Positioned(
            left: 16,
            bottom: 18,
            child: _MiniCareCard(
              icon: Icons.favorite_rounded,
              color: const Color(0xFFF9A8D4),
              backgroundColor: cardColor,
            ),
          ),
          Positioned(
            right: 16,
            top: 8,
            child: _MiniCareCard(
              icon: Icons.monitor_heart_rounded,
              color: const Color(0xFFA78BFA),
              backgroundColor: cardColor,
            ),
          ),
          Positioned(
            child: Container(
              width: 156,
              height: 156,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.white.withValues(alpha: 0.92),
                    const Color(0xFFF3ECFF),
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: primaryColor.withValues(alpha: 0.14),
                    blurRadius: 24,
                    offset: const Offset(0, 16),
                  ),
                ],
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Positioned(
                    top: 34,
                    child: Icon(
                      Icons.favorite_rounded,
                      color: primaryColor,
                      size: 26,
                    ),
                  ),
                  Positioned(
                    bottom: 34,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _AvatarBubble(
                          icon: Icons.elderly_rounded,
                          color: accentColor,
                        ),
                        const SizedBox(width: 10),
                        _AvatarBubble(
                          icon: Icons.child_care_rounded,
                          color: const Color(0xFFF9A8D4),
                        ),
                        const SizedBox(width: 10),
                        _AvatarBubble(
                          icon: Icons.volunteer_activism_rounded,
                          color: primaryColor,
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    top: 62,
                    child: Icon(
                      Icons.groups_rounded,
                      color: const Color(0xFF6D4ACF),
                      size: 46,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MiniCareCard extends StatelessWidget {
  const _MiniCareCard({
    required this.icon,
    required this.color,
    required this.backgroundColor,
  });

  final IconData icon;
  final Color color;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.16),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Icon(icon, color: color, size: 24),
    );
  }
}

class _AvatarBubble extends StatelessWidget {
  const _AvatarBubble({required this.icon, required this.color});

  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 34,
      height: 34,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.16),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: 18, color: color),
    );
  }
}
