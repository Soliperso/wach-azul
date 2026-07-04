import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/quiz_scaffold.dart';
import '../providers/waitlist_controller.dart';

class EmailCaptureScreen extends ConsumerStatefulWidget {
  const EmailCaptureScreen({super.key});

  @override
  ConsumerState<EmailCaptureScreen> createState() => _EmailCaptureScreenState();
}

class _EmailCaptureScreenState extends ConsumerState<EmailCaptureScreen> {
  final _emailController = TextEditingController();
  String? _validationError;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _submit() {
    final controller = ref.read(waitlistControllerProvider.notifier);
    final email = _emailController.text;
    if (!controller.isValidEmail(email)) {
      setState(() => _validationError = 'That email doesn’t look right.');
      return;
    }
    setState(() => _validationError = null);
    controller.submit(email);
  }

  @override
  Widget build(BuildContext context) {
    final status = ref.watch(waitlistControllerProvider);

    if (status == WaitlistStatus.success) {
      return QuizScaffold(
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(AppSpacing.l),
              decoration: const BoxDecoration(
                color: AppColors.successTint,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_circle,
                color: AppColors.success,
                size: 64,
              ),
            ),
            const SizedBox(height: AppSpacing.l),
            Text('You’re on the list!', style: AppTypography.headline),
            const SizedBox(height: AppSpacing.s),
            Text(
              'We’ll email you when the full app is ready.\nSaha!',
              style: AppTypography.bodySoft,
              textAlign: TextAlign.center,
            ),
          ],
        ),
        bottomAction: ElevatedButton(
          onPressed: () => context.go(AppRoutes.results),
          child: const Text('Back to your score card'),
        ),
      );
    }

    return QuizScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: AppSpacing.xxl),
          Text('Want to actually learn it?', style: AppTypography.headline),
          const SizedBox(height: AppSpacing.s),
          Text(
            'We’re building the full app — real lessons in Darja and '
            'Kabyle, made for the diaspora. Leave your email and be first in.',
            style: AppTypography.bodySoft,
          ),
          const SizedBox(height: AppSpacing.xl),
          TextField(
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
            autocorrect: false,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _submit(),
            decoration: InputDecoration(
              hintText: 'you@example.com',
              errorText: _validationError,
            ),
          ),
          if (status == WaitlistStatus.failure) ...[
            const SizedBox(height: AppSpacing.m),
            Text(
              'Couldn’t reach the server — check your connection and try again.',
              style: AppTypography.caption.copyWith(color: AppColors.error),
            ),
          ],
          const SizedBox(height: AppSpacing.m),
          Text(
            'One email when we launch. No spam, wallah.',
            style: AppTypography.caption,
          ),
        ],
      ),
      bottomAction: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ElevatedButton(
            onPressed: status == WaitlistStatus.submitting ? null : _submit,
            child: Text(
              status == WaitlistStatus.submitting
                  ? 'Joining…'
                  : 'Join the waitlist',
            ),
          ),
          TextButton(
            onPressed: () => context.go(AppRoutes.results),
            child: const Text('No thanks'),
          ),
        ],
      ),
    );
  }
}
