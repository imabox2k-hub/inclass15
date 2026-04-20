import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

enum AnswerState { idle, correct, wrong }

class AnswerButton extends StatelessWidget {
  final String text;
  final AnswerState state;
  final VoidCallback? onTap;

  const AnswerButton({
    super.key,
    required this.text,
    required this.state,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = _stateColors();
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: colors['bg'],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: colors['border']!, width: 2),
          boxShadow: [
            BoxShadow(
              color: colors['shadow']!.withOpacity(0.15),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: colors['text'],
                ),
              ),
            ),
            if (state == AnswerState.correct)
              SvgPicture.asset(
                'assets/icons/correct.svg',
                width: 28,
                height: 28,
              ),
            if (state == AnswerState.wrong)
              SvgPicture.asset('assets/icons/wrong.svg', width: 28, height: 28),
          ],
        ),
      ),
    );
  }

  Map<String, Color> _stateColors() {
    switch (state) {
      case AnswerState.correct:
        return {
          'bg': const Color(0xFFD1FAE5),
          'border': const Color(0xFF10B981),
          'text': const Color(0xFF065F46),
          'shadow': const Color(0xFF10B981),
        };
      case AnswerState.wrong:
        return {
          'bg': const Color(0xFFFEE2E2),
          'border': const Color(0xFFEF4444),
          'text': const Color(0xFF7F1D1D),
          'shadow': const Color(0xFFEF4444),
        };
      default:
        return {
          'bg': Colors.white,
          'border': const Color(0xFFE2E8F0),
          'text': const Color(0xFF1E293B),
          'shadow': const Color(0xFF94A3B8),
        };
    }
  }
}
