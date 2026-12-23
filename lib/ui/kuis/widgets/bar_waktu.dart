import 'package:flutter/material.dart';

class BarWaktu extends StatelessWidget {
  const BarWaktu({
    required this.progress,
    required this.detikTersisa,
    super.key,
  });

  final double progress;
  final int detikTersisa;

  @override
  Widget build(BuildContext context) {
    final warna = progress < 0.25
        ? const Color(0xFFBA1A1A)
        : Theme.of(context).colorScheme.primary;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'WAKTU TERSISA',
              style: Theme.of(context).textTheme.labelSmall
                  ?.copyWith(letterSpacing: 1.1, fontWeight: FontWeight.w700),
            ),
            Text(
              '$detikTersisa detik',
              style: Theme.of(context).textTheme.labelMedium
                  ?.copyWith(color: warna, fontWeight: FontWeight.w700),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            key: const ValueKey('time-progress'),
            value: progress.clamp(0, 1),
            minHeight: 8,
            backgroundColor: const Color(0xFFF2DEE0),
            valueColor: AlwaysStoppedAnimation<Color>(warna),
          ),
        ),
      ],
    );
  }
}
