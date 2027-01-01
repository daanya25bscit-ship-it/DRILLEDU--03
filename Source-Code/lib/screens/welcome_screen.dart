import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../widgets/app_button.dart';

class WelcomeScreen extends StatelessWidget {
  final VoidCallback onLogin;
  final VoidCallback onExplore;

  const WelcomeScreen({
    super.key,
    required this.onLogin,
    required this.onExplore,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            children: [
              const Spacer(),
              Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  color: AppTheme.safetyNavy,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.safetyNavy.withValues(alpha: 0.2),
                      blurRadius: 16,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: const Stack(
                  alignment: Alignment.center,
                  children: [
                    Icon(
                      Icons.shield_outlined,
                      size: 60,
                      color: Colors.white,
                    ),
                    Icon(
                      Icons.school,
                      size: 26,
                      color: AppTheme.safetyOrangeLight,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'DrillEdu',
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.safetyNavy,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Learn the drill. Stay safe.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: AppTheme.textSecondary,
                ),
              ),
              const Spacer(),
              AppButton(
                label: 'Login',
                icon: Icons.login,
                onPressed: onLogin,
              ),
              const SizedBox(height: 12),
              AppButton(
                label: 'Explore',
                icon: Icons.explore_outlined,
                variant: AppButtonVariant.secondary,
                onPressed: onExplore,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
