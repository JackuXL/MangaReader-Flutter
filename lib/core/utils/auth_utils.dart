import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../l10n/app_localizations.dart';
import '../../features/auth/providers/auth_provider.dart';

/// Shows a login required dialog and navigates to login page if user confirms.
/// Returns true if user is already authenticated, false otherwise.
Future<bool> checkAuthAndShowDialog(BuildContext context, WidgetRef ref) async {
  final authState = ref.read(authControllerProvider);
  final isAuthenticated = authState.valueOrNull != null;

  if (isAuthenticated) {
    return true;
  }

  final l10n = AppLocalizations.of(context);
  
  final result = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(l10n.loginRequired),
      content: Text(l10n.loginRequiredMessage),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text(MaterialLocalizations.of(context).cancelButtonLabel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, true),
          child: Text(l10n.login),
        ),
      ],
    ),
  );

  if (result == true && context.mounted) {
    context.push('/login');
  }

  return false;
}

