import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:piantala/core/errors/app_exception.dart';
import 'package:piantala/core/theme/build_context_extensions.dart';
import 'package:piantala/data/services/notification_service.dart';
import 'package:piantala/domain/entities/user_entity.dart';
import 'package:piantala/l10n/app_localizations.dart';
import 'package:piantala/presentation/providers/auth_providers.dart';
import 'package:piantala/presentation/providers/locale_providers.dart';
import 'package:piantala/presentation/providers/notification_providers.dart';
import 'package:piantala/presentation/screens/profile/profile_metrics.dart';
import 'package:piantala/presentation/screens/profile/profile_palette.dart';
import 'package:piantala/presentation/screens/profile/widgets/profile_board.dart';
import 'package:piantala/presentation/screens/profile/widgets/profile_dialogs.dart';
import 'package:piantala/presentation/widgets/common/wall_backdrop.dart';
import 'package:piantala/presentation/widgets/main_scaffold.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen>
    with WidgetsBindingObserver {
  static const _defaultAvatarAsset = 'assets/avatars/avatar_frog.png';

  bool _notificationsGranted = false;
  bool _cameraGranted = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    unawaited(_refreshPermissions());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      unawaited(_refreshPermissions());
    }
  }

  Future<void> _refreshPermissions() async {
    final notif = await NotificationService.instance.arePermissionsGranted();
    final camera = (await Permission.camera.status).isGranted;
    if (!mounted) return;
    setState(() {
      _notificationsGranted = notif;
      _cameraGranted = camera;
    });
  }

  String _resolveDisplayName(UserEntity? user, AppLocalizations l10n) {
    final name = user?.displayName?.trim();
    if (name != null && name.isNotEmpty) return name;
    final email = user?.email?.trim();
    if (email != null && email.contains('@')) {
      final local = email.split('@').first.trim();
      if (local.isNotEmpty) return local;
    }
    return l10n.profilePolaroidDefaultName;
  }

  Future<void> _pickAvatar(String? currentAvatarId) async {
    final selected = await showAvatarDialog(
      context: context,
      initialAvatarId: currentAvatarId,
    );
    if (!mounted || selected == null) return;
    await ref.read(profileAvatarIdProvider.notifier).set(selected);
  }

  Future<void> _editName(UserEntity? user, AppLocalizations l10n) async {
    if (user == null) return;
    final currentName = _resolveDisplayName(user, l10n);
    final updated = await showEditNameDialog(
      context: context,
      initialName: currentName,
    );
    if (updated == null || !mounted) return;
    await ref.read(authControllerProvider.notifier).updateDisplayName(updated);
  }

  Future<void> _pickReminderTime(
    int hour,
    int minute,
    AppLocalizations l10n,
  ) async {
    final picked = await showReminderTimeDialog(
      context: context,
      initialHour: hour,
      initialMinute: minute,
    );
    if (picked == null || !mounted) return;
    await ref.read(reminderHourProvider.notifier).set(picked.hour);
    await ref.read(reminderMinuteProvider.notifier).set(picked.minute);
    unawaited(ref.refresh(notificationsSyncControllerProvider.future));

    if (!mounted) return;
    final formatted =
        '${picked.hour.toString().padLeft(2, '0')}:'
        '${picked.minute.toString().padLeft(2, '0')}';
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.settingsReminderUpdated(formatted)),
        behavior: SnackBarBehavior.floating,
        backgroundColor: context.piantala.leafGreen,
      ),
    );
  }

  Future<void> _pickLanguage(Locale currentLocale) async {
    final selected = await showLanguageDialog(
      context: context,
      initialLocale: currentLocale,
    );
    if (selected == null || !mounted) return;
    await ref.read(appLocaleProvider.notifier).setLocale(selected);
  }

  Future<void> _confirmAndDeleteAccount(AppLocalizations l10n) async {
    final confirmed = await showDeleteAccountConfirmDialog(context: context);
    if (confirmed != true || !mounted) return;

    await ref.read(authControllerProvider.notifier).deleteAccount();
    if (!mounted) return;

    final authState = ref.read(authControllerProvider);
    if (authState.hasError) {
      final error = authState.error;
      final message = error is DeleteAccountException
          ? error.message
          : l10n.settingsDeleteAccountDialogTitle;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final user = ref.watch(currentUserProvider);
    final hour = ref.watch(reminderHourProvider);
    final minute = ref.watch(reminderMinuteProvider);
    final locale = ref.watch(appLocaleProvider);
    final avatarId = ref.watch(profileAvatarIdProvider);

    ref.watch(notificationsSyncControllerProvider);

    final String? resolvedPhotoUrl;
    final String resolvedDefaultAvatar;

    if (avatarId != null && avatarId.isNotEmpty) {
      resolvedPhotoUrl = null;
      resolvedDefaultAvatar = 'assets/avatars/avatar_$avatarId.png';
    } else if (user?.photoUrl != null && user!.photoUrl!.isNotEmpty) {
      resolvedPhotoUrl = user.photoUrl;
      resolvedDefaultAvatar = _defaultAvatarAsset;
    } else {
      resolvedPhotoUrl = null;
      resolvedDefaultAvatar = _defaultAvatarAsset;
    }

    final timeText =
        '${hour.toString().padLeft(2, '0')}:'
        '${minute.toString().padLeft(2, '0')}';
    final languageLabel = locale.languageCode == 'en'
        ? l10n.profileLanguageNativeEnglish
        : l10n.profileLanguageNativeItalian;

    return MainScaffold(
      backgroundColor: ProfilePalette.wall,
      waveBackdrop: ProfilePalette.wall,
      child: WallBackdrop(
        wallColor: ProfilePalette.wall,
        lightColor: ProfilePalette.wallLight,
        shadeColor: ProfilePalette.wallShade,
        child: SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.only(
              bottom: ProfileMetrics.navigationReserve,
            ),
            child: ProfileBoard(
              displayName: _resolveDisplayName(user, l10n),
              photoUrl: resolvedPhotoUrl,
              defaultAvatarAsset: resolvedDefaultAvatar,
              isUploadingAvatar: false,
              reminderText: timeText,
              languageLabel: languageLabel,
              notificationsGranted: _notificationsGranted,
              cameraGranted: _cameraGranted,
              onPhotoTap: () => _pickAvatar(avatarId),
              onNameTap: () => _editName(user, l10n),
              onReminderTap: () => _pickReminderTime(hour, minute, l10n),
              onLanguageTap: () => _pickLanguage(locale),
              onPermissionsTap: () => showPermissionsDialog(
                context: context,
                notificationsGranted: _notificationsGranted,
                cameraGranted: _cameraGranted,
                onReturnedFromSettings: _refreshPermissions,
              ),
              onAccountTap: () => showAccountDialog(
                context: context,
                email: user?.email,
                onSignOut: () =>
                    ref.read(authControllerProvider.notifier).signOut(),
                onDeleteAccount: () => _confirmAndDeleteAccount(l10n),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
