import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../auth/providers/auth_provider.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../core/storage/grid_settings_provider.dart';
import '../../../core/storage/avatar_provider.dart';
import '../../../core/storage/orientation_provider.dart';
import '../../../l10n/app_localizations.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  Widget _buildGridSettingsTile(
      BuildContext context, WidgetRef ref, AppLocalizations l10n) {
    final gridSettings = ref.watch(gridSettingsProvider);

    return ListTile(
      leading: const Icon(Icons.grid_view),
      title: Text(l10n.gridColumns),
      subtitle: Text(
          '${l10n.portrait}: ${gridSettings.portraitColumns}, ${l10n.landscape}: ${gridSettings.landscapeColumns}'),
      trailing: const Icon(Icons.chevron_right),
      onTap: () {
        showDialog(
          context: context,
          builder: (dialogContext) => _GridSettingsDialog(ref: ref, l10n: l10n),
        );
      },
    );
  }

  Widget _buildOrientationTile(
      BuildContext context, WidgetRef ref, AppLocalizations l10n) {
    final orientationAsync = ref.watch(orientationControllerProvider);
    final orientation = orientationAsync.valueOrNull ?? OrientationLock.auto;

    String getOrientationLabel(OrientationLock o) {
      switch (o) {
        case OrientationLock.auto:
          return l10n.orientationAuto;
        case OrientationLock.portrait:
          return l10n.orientationPortrait;
        case OrientationLock.landscape:
          return l10n.orientationLandscape;
      }
    }

    return ListTile(
      leading: const Icon(Icons.screen_rotation),
      title: Text(l10n.lockOrientation),
      subtitle: Text(getOrientationLabel(orientation)),
      trailing: const Icon(Icons.chevron_right),
      onTap: () {
        showDialog(
          context: context,
          builder: (ctx) => SimpleDialog(
            title: Text(l10n.lockOrientation),
            children: OrientationLock.values.map((o) {
              return RadioListTile<OrientationLock>(
                title: Text(getOrientationLabel(o)),
                value: o,
                groupValue: orientation,
                onChanged: (val) {
                  if (val != null) {
                    ref
                        .read(orientationControllerProvider.notifier)
                        .setOrientation(val);
                  }
                  Navigator.pop(ctx);
                },
              );
            }).toList(),
          ),
        );
      },
    );
  }

  Widget _buildAvatar(BuildContext context, WidgetRef ref, String? username) {
    final avatarAsync = ref.watch(avatarControllerProvider);
    final avatarUrl = avatarAsync.valueOrNull;

    if (avatarUrl == null || avatarUrl.isEmpty) {
      return CircleAvatar(
        radius: 40,
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        child: Text(
          (username ?? 'U')[0].toUpperCase(),
          style: TextStyle(
              fontSize: 32,
              color: Theme.of(context).colorScheme.onPrimaryContainer),
        ),
      );
    } else {
      return ClipOval(
        child: SizedBox(
          width: 80,
          height: 80,
          child: ExtendedImage.network(
            avatarUrl,
            fit: BoxFit.cover,
            cache: true,
            cacheWidth: 160, // Limit cache size for faster loading
            loadStateChanged: (ExtendedImageState state) {
              switch (state.extendedImageLoadState) {
                case LoadState.loading:
                  return Container(
                    color: Theme.of(context).colorScheme.primaryContainer,
                    child: const Center(
                      child: SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    ),
                  );
                case LoadState.failed:
                  return CircleAvatar(
                    radius: 40,
                    backgroundColor:
                        Theme.of(context).colorScheme.primaryContainer,
                    child: Text(
                      (username ?? 'U')[0].toUpperCase(),
                      style: TextStyle(
                          fontSize: 32,
                          color:
                              Theme.of(context).colorScheme.onPrimaryContainer),
                    ),
                  );
                case LoadState.completed:
                  return null; // Use default rendering
              }
            },
          ),
        ),
      );
    }
  }

  void _showAvatarDialog(BuildContext context, WidgetRef ref,
      AppLocalizations l10n, String? username) {
    showDialog(
      context: context,
      builder: (dialogContext) => _AvatarSelectionDialog(
        ref: ref,
        l10n: l10n,
        username: username,
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final authState = ref.watch(authControllerProvider);
    final user = authState.valueOrNull;
    final themeMode = ref.watch(themeControllerProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settings)),
      body: ListView(
        children: [
          if (user != null) ...[
            const SizedBox(height: 24),
            Center(
              child: GestureDetector(
                onTap: () =>
                    _showAvatarDialog(context, ref, l10n, user.username),
                child: Stack(
                  children: [
                    _buildAvatar(context, ref, user.username),
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.primary,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.edit,
                          size: 16,
                          color: Theme.of(context).colorScheme.onPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: Text(
                user.username ?? 'User',
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 24),
          ],
          const Divider(),
          ListTile(
            leading: const Icon(Icons.download),
            title: Text(l10n.downloads),
            onTap: () {
              context.push('/downloads');
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.brightness_6),
            title: Text(l10n.theme),
            subtitle: Text(themeMode == ThemeMode.system
                ? l10n.auto
                : (themeMode == ThemeMode.dark
                    ? l10n.darkMode
                    : l10n.lightMode)),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              showDialog(
                context: context,
                builder: (context) => SimpleDialog(
                  title: Text(l10n.theme),
                  children: [
                    RadioListTile<ThemeMode>(
                      title: Text(l10n.auto),
                      value: ThemeMode.system,
                      groupValue: themeMode,
                      onChanged: (val) {
                        ref
                            .read(themeControllerProvider.notifier)
                            .setTheme(val!);
                        Navigator.pop(context);
                      },
                    ),
                    RadioListTile<ThemeMode>(
                      title: Text(l10n.lightMode),
                      value: ThemeMode.light,
                      groupValue: themeMode,
                      onChanged: (val) {
                        ref
                            .read(themeControllerProvider.notifier)
                            .setTheme(val!);
                        Navigator.pop(context);
                      },
                    ),
                    RadioListTile<ThemeMode>(
                      title: Text(l10n.darkMode),
                      value: ThemeMode.dark,
                      groupValue: themeMode,
                      onChanged: (val) {
                        ref
                            .read(themeControllerProvider.notifier)
                            .setTheme(val!);
                        Navigator.pop(context);
                      },
                    ),
                  ],
                ),
              );
            },
          ),
          _buildGridSettingsTile(context, ref, l10n),
          _buildOrientationTile(context, ref, l10n),
          const Divider(),
          if (user != null)
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title:
                  Text(l10n.logout, style: const TextStyle(color: Colors.red)),
              onTap: () async {
                // Show logout confirmation dialog
                final confirmed = await showDialog<bool>(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: Text(l10n.logoutConfirm),
                    content: Text(l10n.logoutConfirmMessage),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(ctx, false),
                        child: Text(l10n.cancel),
                      ),
                      FilledButton(
                        onPressed: () => Navigator.pop(ctx, true),
                        style: FilledButton.styleFrom(
                          backgroundColor: Colors.red,
                        ),
                        child: Text(l10n.logout),
                      ),
                    ],
                  ),
                );
                if (confirmed == true && context.mounted) {
                  await ref.read(authControllerProvider.notifier).logout();
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(l10n.logoutSuccess),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  }
                }
              },
            )
          else
            ListTile(
              leading: Icon(Icons.login,
                  color: Theme.of(context).colorScheme.primary),
              title: Text(l10n.login,
                  style:
                      TextStyle(color: Theme.of(context).colorScheme.primary)),
              onTap: () {
                context.push('/login');
              },
            ),
        ],
      ),
    );
  }
}

class _AvatarSelectionDialog extends ConsumerWidget {
  final WidgetRef ref;
  final AppLocalizations l10n;
  final String? username;

  const _AvatarSelectionDialog({
    required this.ref,
    required this.l10n,
    this.username,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentAvatarUrl = ref.watch(avatarControllerProvider).valueOrNull;
    final avatarUrlsAsync = ref.watch(avatarUrlsProvider);

    return AlertDialog(
      title: Text(l10n.changeAvatar),
      content: avatarUrlsAsync.when(
        data: (urls) {
          if (urls.isEmpty) {
            return SizedBox(
              width: double.maxFinite,
              height: 100,
              child: Center(child: Text(l10n.error)),
            );
          }

          // Total items = default + cloud avatars
          final totalCount = 1 + urls.length;

          return SizedBox(
            width: double.maxFinite,
            child: GridView.builder(
              shrinkWrap: true,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: totalCount,
              itemBuilder: (context, index) {
                // First item is default avatar
                if (index == 0) {
                  final isSelected =
                      currentAvatarUrl == null || currentAvatarUrl.isEmpty;
                  return GestureDetector(
                    onTap: () {
                      ref
                          .read(avatarControllerProvider.notifier)
                          .setAvatar(null);
                      Navigator.pop(context);
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: isSelected
                            ? Border.all(
                                color: Theme.of(context).colorScheme.primary,
                                width: 3,
                              )
                            : null,
                      ),
                      child: CircleAvatar(
                        radius: 28,
                        backgroundColor:
                            Theme.of(context).colorScheme.primaryContainer,
                        child: Text(
                          (username ?? 'U')[0].toUpperCase(),
                          style: TextStyle(
                            fontSize: 20,
                            color: Theme.of(context)
                                .colorScheme
                                .onPrimaryContainer,
                          ),
                        ),
                      ),
                    ),
                  );
                }

                // Cloud avatars
                final avatarUrl = urls[index - 1];
                final isSelected = currentAvatarUrl == avatarUrl;

                return GestureDetector(
                  onTap: () {
                    ref
                        .read(avatarControllerProvider.notifier)
                        .setAvatar(avatarUrl);
                    Navigator.pop(context);
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: isSelected
                          ? Border.all(
                              color: Theme.of(context).colorScheme.primary,
                              width: 3,
                            )
                          : null,
                    ),
                    child: ClipOval(
                      child: SizedBox(
                        width: 56,
                        height: 56,
                        child: ExtendedImage.network(
                          avatarUrl,
                          fit: BoxFit.cover,
                          cache: true,
                          cacheWidth:
                              112, // Limit cache size for faster loading
                          loadStateChanged: (ExtendedImageState state) {
                            switch (state.extendedImageLoadState) {
                              case LoadState.loading:
                                return Container(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .primaryContainer,
                                  child: const Center(
                                    child: SizedBox(
                                      width: 16,
                                      height: 16,
                                      child: CircularProgressIndicator(
                                          strokeWidth: 2),
                                    ),
                                  ),
                                );
                              case LoadState.failed:
                                return Container(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .primaryContainer,
                                  child: const Center(
                                    child: Icon(Icons.broken_image,
                                        size: 20, color: Colors.grey),
                                  ),
                                );
                              case LoadState.completed:
                                return null; // Use default rendering
                            }
                          },
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
        loading: () => const SizedBox(
          width: double.maxFinite,
          height: 100,
          child: Center(child: CircularProgressIndicator()),
        ),
        error: (_, __) => SizedBox(
          width: double.maxFinite,
          height: 100,
          child: Center(child: Text(l10n.error)),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
      ],
    );
  }
}

class _GridSettingsDialog extends ConsumerStatefulWidget {
  final WidgetRef ref;
  final AppLocalizations l10n;

  const _GridSettingsDialog({required this.ref, required this.l10n});

  @override
  ConsumerState<_GridSettingsDialog> createState() =>
      _GridSettingsDialogState();
}

class _GridSettingsDialogState extends ConsumerState<_GridSettingsDialog> {
  late int _portraitColumns;
  late int _landscapeColumns;

  @override
  void initState() {
    super.initState();
    final settings = ref.read(gridSettingsProvider);
    _portraitColumns = settings.portraitColumns;
    _landscapeColumns = settings.landscapeColumns;
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.l10n.gridColumns),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Portrait columns
          Row(
            children: [
              Expanded(
                child: Text(widget.l10n.portrait),
              ),
              IconButton(
                icon: const Icon(Icons.remove),
                onPressed: _portraitColumns > 2
                    ? () => setState(() => _portraitColumns--)
                    : null,
              ),
              Text(
                '$_portraitColumns',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              IconButton(
                icon: const Icon(Icons.add),
                onPressed: _portraitColumns < 6
                    ? () => setState(() => _portraitColumns++)
                    : null,
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Landscape columns
          Row(
            children: [
              Expanded(
                child: Text(widget.l10n.landscape),
              ),
              IconButton(
                icon: const Icon(Icons.remove),
                onPressed: _landscapeColumns > 3
                    ? () => setState(() => _landscapeColumns--)
                    : null,
              ),
              Text(
                '$_landscapeColumns',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              IconButton(
                icon: const Icon(Icons.add),
                onPressed: _landscapeColumns < 10
                    ? () => setState(() => _landscapeColumns++)
                    : null,
              ),
            ],
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(widget.l10n.cancel),
        ),
        FilledButton(
          onPressed: () {
            ref
                .read(gridSettingsProvider.notifier)
                .setPortraitColumns(_portraitColumns);
            ref
                .read(gridSettingsProvider.notifier)
                .setLandscapeColumns(_landscapeColumns);
            Navigator.pop(context);
          },
          child: Text(widget.l10n.confirm),
        ),
      ],
    );
  }
}
