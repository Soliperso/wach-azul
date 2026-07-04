import 'package:flutter/material.dart';

import '../theme/app_spacing.dart';

/// Shared page shell: safe area, consistent padding, content width capped
/// for iPad, and a pinned bottom action slot.
class QuizScaffold extends StatelessWidget {
  const QuizScaffold({
    super.key,
    required this.body,
    this.header,
    this.bottomAction,
    this.scrollable = true,
  });

  /// Optional row rendered above the body (e.g. round progress).
  final Widget? header;
  final Widget body;

  /// Pinned above the bottom safe area (e.g. the Continue button).
  final Widget? bottomAction;
  final bool scrollable;

  @override
  Widget build(BuildContext context) {
    final content = Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (header != null) ...[
            const SizedBox(height: AppSpacing.l),
            header!,
            const SizedBox(height: AppSpacing.xl),
          ] else
            const SizedBox(height: AppSpacing.xxl),
          if (scrollable)
            Expanded(child: SingleChildScrollView(child: body))
          else
            Expanded(child: body),
          if (bottomAction != null) ...[
            const SizedBox(height: AppSpacing.l),
            bottomAction!,
          ],
          const SizedBox(height: AppSpacing.l),
        ],
      ),
    );

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppSpacing.contentMaxWidth,
            ),
            child: content,
          ),
        ),
      ),
    );
  }
}
