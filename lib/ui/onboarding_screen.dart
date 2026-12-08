import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/privacy_policy.dart';
import '../data/settings_repository.dart';
import '../l10n/app_localizations.dart';
import '../logic/media_permission_view_model.dart';
import '../logic/onboarding_view_model.dart';
import '../logic/settings_view_model.dart';
import 'app_shell.dart';
import 'theme.dart';

/// S01. Shown once, in place of S02.
class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) => ChangeNotifierProvider(
    create: (context) => OnboardingViewModel(
      context.read<SettingsRepository>(),
      context.read<MediaPermissionViewModel>(),
    ),
    child: const _Onboarding(),
  );
}

class _Onboarding extends StatelessWidget {
  const _Onboarding();

  Future<void> _finish(BuildContext context, {required bool allow}) async {
    final navigator = Navigator.of(context);
    await context.read<OnboardingViewModel>().finish(requestAccess: allow);
    navigator.pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const AppShell()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final model = context.watch<OnboardingViewModel>();
    final settings = context.watch<SettingsViewModel>();
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsetsDirectional.fromSTEB(
                  Space.s16,
                  Space.s24 * 2,
                  Space.s16,
                  Space.s16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: Space.s16,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: Space.s24),
                      child: Column(
                        spacing: 12,
                        children: [
                          Icon(
                            Icons.image,
                            size: 64,
                            color: theme.colorScheme.primary,
                          ),
                          Text(
                            l10n.onboardingTitle,
                            textAlign: TextAlign.center,
                            style: theme.textTheme.titleLarge,
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(Space.s16),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(Radii.md),
                      ),
                      child: Column(
                        spacing: Space.s8,
                        children: [
                          _Point(
                            Icons.image,
                            l10n.onboardingPermissionTitle,
                            l10n.onboardingPermissionBody,
                          ),
                          _Point(
                            Icons.lock,
                            l10n.onboardingPrivacyTitle,
                            l10n.onboardingPrivacyBody,
                          ),
                          _Point(
                            Icons.delete,
                            l10n.onboardingControlTitle,
                            l10n.onboardingControlBody,
                          ),
                        ],
                      ),
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(l10n.onboardingAnalyticsTitle),
                      subtitle: Text(l10n.onboardingAnalyticsBody),
                      value: settings.analytics,
                      onChanged: settings.setAnalytics,
                    ),
                    TextButton(
                      onPressed: () => launchUrl(
                        privacyPolicyUri(l10n.localeName),
                        mode: LaunchMode.externalApplication,
                      ),
                      child: Text(l10n.onboardingPolicyLink),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(
                Space.s16,
                Space.s8,
                Space.s16,
                Space.s16,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: Space.s8,
                children: [
                  TextButton(
                    onPressed: model.busy
                        ? null
                        : () => _finish(context, allow: false),
                    child: Text(l10n.onboardingLater),
                  ),
                  FilledButton(
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(56),
                    ),
                    onPressed: model.busy
                        ? null
                        : () => _finish(context, allow: true),
                    child: Text(
                      l10n.onboardingAllow,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Point extends StatelessWidget {
  const _Point(this.icon, this.title, this.body);

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurfaceVariant;
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 64),
      child: Row(
        spacing: 12,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(Radii.sm),
            ),
            child: Icon(icon, color: muted),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: theme.textTheme.bodyLarge),
                Text(
                  body,
                  style: theme.textTheme.bodyMedium!.copyWith(color: muted),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
