import 'package:flutter/material.dart';
import 'package:nusa_kuis/ui/core/motion.dart';

class PilihanJawaban extends StatelessWidget {
  const PilihanJawaban({
    required this.teks,
    required this.indeks,
    required this.dipilih,
    required this.benar,
    required this.terkunci,
    required this.onTap,
    super.key,
  });

  final String teks;
  final int indeks;
  final bool dipilih;
  final bool benar;
  final bool terkunci;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final Color warnaLatar;
    final Color warnaTeks;
    final Color warnaBingkai;

    if (terkunci && benar) {
      warnaLatar = const Color(0xFFDCFCE7);
      warnaTeks = const Color(0xFF14532D);
      warnaBingkai = const Color(0xFF15803D);
    } else if (terkunci && dipilih) {
      warnaLatar = const Color(0xFFFFDAD6);
      warnaTeks = const Color(0xFF93000A);
      warnaBingkai = const Color(0xFFBA1A1A);
    } else {
      warnaLatar = Colors.white;
      warnaTeks = const Color(0xFF24191A);
      warnaBingkai = const Color(0xFFF2DEE0);
    }

    return AnimatedContainer(
      key: ValueKey('answer-$teks'),
      duration: motionDuration(context, const Duration(milliseconds: 280)),
      curve: motionCurve,
      decoration: BoxDecoration(
        color: warnaLatar,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: warnaBingkai, width: 1.5),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: terkunci ? null : onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
            child: Row(
              children: [
                AnimatedContainer(
                  duration: motionDuration(
                    context,
                    const Duration(milliseconds: 280),
                  ),
                  curve: motionCurve,
                  width: 34,
                  height: 34,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: terkunci && (benar || dipilih)
                        ? warnaBingkai
                        : const Color(0xFFFFF0F1),
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    String.fromCharCode(65 + indeks),
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: terkunci && (benar || dipilih)
                          ? Colors.white
                          : theme.colorScheme.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    teks,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: warnaTeks,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                if (terkunci && benar)
                  const Icon(
                    Icons.check_circle_rounded,
                    color: Color(0xFF15803D),
                  )
                else if (terkunci && dipilih)
                  const Icon(Icons.cancel_rounded, color: Color(0xFFBA1A1A)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
