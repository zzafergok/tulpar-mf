import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/auth/auth_state_provider.dart';
import '../../../../core/widgets/index.dart';

class FoundationAuthDemo extends ConsumerWidget {
  const FoundationAuthDemo({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authStatus = ref.watch(authStateProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: const AppAppBar(title: Text('Auth Foundation Demo')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppCard(
              child: Column(
                children: [
                  const Icon(Icons.security, size: 48),
                  const SizedBox(height: 16),
                  Text(
                    'Current Status: ${authStatus.name.toUpperCase()}',
                    style: theme.textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'GoRouter redirect logic follows this status automatically.',
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            AppButton.primary(
              onPressed: () => ref.read(authStateProvider.notifier).login(),
              child: const Text('Simulate Login (authenticated)'),
            ),
            const SizedBox(height: 12),
            AppButton.secondary(
              onPressed: () => ref.read(authStateProvider.notifier).logout(),
              child: const Text('Simulate Logout (unauthenticated)'),
            ),
            const SizedBox(height: 12),
            AppButton.ghost(
              onPressed: () => ref.read(authStateProvider.notifier).completeInitialCheck(),
              child: const Text('Complete Initial Check'),
            ),
          ],
        ),
      ),
    );
  }
}
