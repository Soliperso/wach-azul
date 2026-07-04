import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/bouncy_card.dart';
import '../logic/gate_challenge.dart';

/// Parental gate (PRD §3.1 / §7): a quick multiplication guards the parent
/// zone. Deliberately calm and adult — no mascot, no celebration.
class ParentGateScreen extends StatefulWidget {
  const ParentGateScreen({super.key});

  @override
  State<ParentGateScreen> createState() => _ParentGateScreenState();
}

class _ParentGateScreenState extends State<ParentGateScreen> {
  GateChallenge _challenge = GateChallenge.random();
  String _entry = '';
  bool _error = false;

  String get _answerText => _challenge.answer.toString();

  void _tapDigit(String digit) {
    if (_error || _entry.length >= _answerText.length) return;
    setState(() => _entry += digit);
    if (_entry.length < _answerText.length) return;
    if (_entry == _answerText) {
      context.go(AppRoutes.parentZone);
      return;
    }
    // Wrong answer: brief error tint, then a fresh challenge.
    setState(() => _error = true);
    Future<void>.delayed(const Duration(milliseconds: 600), () {
      if (!mounted) return;
      setState(() {
        _entry = '';
        _error = false;
        _challenge = GateChallenge.random();
      });
    });
  }

  void _backspace() {
    if (_error || _entry.isEmpty) return;
    setState(() => _entry = _entry.substring(0, _entry.length - 1));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.m),
                child: IconButton(
                  onPressed: () => context.go(AppRoutes.home),
                  icon: const Icon(Icons.close, color: AppColors.inkSoft),
                  tooltip: 'Back to play',
                ),
              ),
            ),
            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.xl,
                    vertical: AppSpacing.l,
                  ),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: AppSpacing.contentMaxWidth,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'For grown-ups',
                          style: AppTypography.title,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: AppSpacing.s),
                        Text(
                          'Answer this to open the parent zone — it keeps '
                          'little fingers in the play area.',
                          style: AppTypography.bodySoft,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: AppSpacing.xl),
                        Text(
                          _challenge.question,
                          style: AppTypography.headline,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: AppSpacing.l),
                        _AnswerDisplay(
                          entry: _entry,
                          length: _answerText.length,
                          error: _error,
                        ),
                        const SizedBox(height: AppSpacing.xl),
                        _Keypad(
                          onDigit: _tapDigit,
                          onBackspace: _backspace,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Shows the digits entered so far, one slot per expected digit.
class _AnswerDisplay extends StatelessWidget {
  const _AnswerDisplay({
    required this.entry,
    required this.length,
    required this.error,
  });

  final String entry;
  final int length;
  final bool error;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 0; i < length; i++)
          AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            width: AppSpacing.kidTapTarget - AppSpacing.l,
            height: AppSpacing.kidTapTarget,
            margin: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: error ? AppColors.errorTint : AppColors.surface,
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(
                color: error ? AppColors.error : AppColors.outline,
                width: 2,
              ),
            ),
            child: Text(
              i < entry.length ? entry[i] : '',
              style: AppTypography.digits,
            ),
          ),
      ],
    );
  }
}

/// Calm 0-9 keypad with a backspace key.
class _Keypad extends StatelessWidget {
  const _Keypad({required this.onDigit, required this.onBackspace});

  final ValueChanged<String> onDigit;
  final VoidCallback onBackspace;

  @override
  Widget build(BuildContext context) {
    const rows = [
      ['1', '2', '3'],
      ['4', '5', '6'],
      ['7', '8', '9'],
      ['', '0', '⌫'],
    ];
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final row in rows)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.m),
            child: Row(
              children: [
                for (final key in row)
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.xs,
                      ),
                      child: key.isEmpty
                          ? const SizedBox(height: AppSpacing.kidTapTarget)
                          : _KeypadKey(
                              label: key,
                              onTap: key == '⌫'
                                  ? onBackspace
                                  : () => onDigit(key),
                            ),
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

class _KeypadKey extends StatelessWidget {
  const _KeypadKey({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return BouncyCard(
      onTap: onTap,
      radius: AppRadius.md,
      padding: EdgeInsets.zero,
      child: SizedBox(
        height: AppSpacing.kidTapTarget,
        child: Center(
          child: label == '⌫'
              ? const Icon(Icons.backspace_outlined, color: AppColors.inkSoft)
              : Text(label, style: AppTypography.digits),
        ),
      ),
    );
  }
}
