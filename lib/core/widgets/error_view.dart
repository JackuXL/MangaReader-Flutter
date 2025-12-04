import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../l10n/app_localizations.dart';

class ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;

  const ErrorView({super.key, required this.message, this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 48, color: Colors.red),
            const SizedBox(height: 16),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh),
                label: const Text('Retry'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Check if an error is a network/connectivity error
bool isNetworkError(Object error) {
  if (error is DioException) {
    // Check common DioException types
    if (error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.sendTimeout ||
        error.type == DioExceptionType.receiveTimeout ||
        error.type == DioExceptionType.connectionError) {
      return true;
    }
    // Check inner error
    if (error.error is SocketException || error.error is HandshakeException) {
      return true;
    }
    // Check for unknown type with network-related errors
    if (error.type == DioExceptionType.unknown) {
      final innerError = error.error;
      if (innerError != null) {
        final innerStr = innerError.toString().toLowerCase();
        if (innerStr.contains('handshake') ||
            innerStr.contains('connection') ||
            innerStr.contains('socket') ||
            innerStr.contains('network')) {
          return true;
        }
      }
    }
  }
  if (error is SocketException || error is HandshakeException) {
    return true;
  }
  // Check error message for common network error patterns
  final errorStr = error.toString().toLowerCase();
  return errorStr.contains('socketexception') ||
      errorStr.contains('connection refused') ||
      errorStr.contains('network is unreachable') ||
      errorStr.contains('no internet') ||
      errorStr.contains('failed host lookup') ||
      errorStr.contains('handshakeexception') ||
      errorStr.contains('connection terminated') ||
      errorStr.contains('connection reset') ||
      errorStr.contains('connection closed');
}

class OfflineView extends StatelessWidget {
  final VoidCallback? onRetry;

  const OfflineView({super.key, this.onRetry});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/icons/app_icon_trans.png',
              width: 100,
              height: 100,
              opacity: const AlwaysStoppedAnimation(0.6),
            ),
            const SizedBox(height: 24),
            Text(
              l10n.offline,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.offlineHint,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
            const SizedBox(height: 32),
            FilledButton.icon(
              onPressed: () => context.push('/downloads'),
              icon: const Icon(Icons.download_done),
              label: Text(l10n.viewCachedManga),
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh),
                label: Text(l10n.refresh),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// A smart error view that shows OfflineView for network errors
class SmartErrorView extends StatelessWidget {
  final Object error;
  final VoidCallback? onRetry;

  const SmartErrorView({super.key, required this.error, this.onRetry});

  @override
  Widget build(BuildContext context) {
    if (isNetworkError(error)) {
      return OfflineView(onRetry: onRetry);
    }
    return ErrorView(message: error.toString(), onRetry: onRetry);
  }
}
