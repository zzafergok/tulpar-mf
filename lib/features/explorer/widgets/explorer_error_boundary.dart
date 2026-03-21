import 'package:flutter/material.dart';

import '../../../core/widgets/index.dart';

/// A widget that catches Flutter rendering errors within its subtree.
///
/// In Flutter, a simple Dart try-catch block within a build method cannot
/// catch exceptions thrown by child widgets during their build phase. This is
/// because widget building is managed by the framework's pipeline, and
/// exceptions are caught and handled by [FlutterError.onError] or
/// [ErrorWidget.builder] before they can propagate to the parent's build method.
///
/// This boundary works by temporarily overriding [ErrorWidget.builder] during
/// the build of its subtree and capturing the error state to display a
/// fallback UI.
class ExplorerErrorBoundary extends StatefulWidget {
  const ExplorerErrorBoundary({required this.child, super.key});

  final Widget child;

  @override
  State<ExplorerErrorBoundary> createState() => _ExplorerErrorBoundaryState();
}

class _ExplorerErrorBoundaryState extends State<ExplorerErrorBoundary> {
  FlutterErrorDetails? _errorDetails;

  @override
  Widget build(BuildContext context) {
    if (_errorDetails != null) {
      return AppAlert(
        variant: AppAlertVariant.error,
        title: 'Render Error',
        message: _errorDetails!.exceptionAsString(),
      );
    }

    // Temporarily override ErrorWidget.builder for this specific build scope.
    // Use a Builder to ensure the override is active only during the
    // construction of the child's subtree nodes.
    return Builder(
      builder: (context) {
        final oldBuilder = ErrorWidget.builder;
        ErrorWidget.builder = (FlutterErrorDetails details) {
          // If a build error occurs in the subtree, capture it and trigger
          // a rebuild of the boundary to show the fallback UI.
          if (mounted) {
            setState(() {
              _errorDetails = details;
            });
          }
          return const SizedBox.shrink();
        };

        // Restore the original builder after this build frame completes.
        // This ensures the custom builder is scoped to this boundary's subtree.
        WidgetsBinding.instance.addPostFrameCallback((_) {
          ErrorWidget.builder = oldBuilder;
        });

        return widget.child;
      },
    );
  }
}
