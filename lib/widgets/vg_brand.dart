import 'package:flutter/material.dart';

class VGBrandHeader extends StatelessWidget {
  const VGBrandHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primary = Theme.of(context).colorScheme.primary;
    final onPrimary = Theme.of(context).colorScheme.onPrimary;
    return Row(
      children: [
        Container(
          width: 38, height: 38,
          decoration: BoxDecoration(color: primary, borderRadius: BorderRadius.circular(10)),
          child: Icon(Icons.mic, size: 20, color: onPrimary),
        ),
        const SizedBox(width: 10),
        RichText(
          text: TextSpan(children: [
            TextSpan(text: 'Voice', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: isDark ? const Color(0xFFF9FAFB) : const Color(0xFF111827), letterSpacing: -0.3)),
            TextSpan(text: 'Gate', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: primary, letterSpacing: -0.3)),
          ]),
        ),
      ],
    );
  }
}

class VGStepIndicator extends StatelessWidget {
  final int currentStep;
  final int totalSteps;
  const VGStepIndicator({super.key, required this.currentStep, required this.totalSteps});

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final doneColor  = isDark ? const Color(0xFF14532D) : const Color(0xFFBBF7D0);
    final idleColor  = isDark ? const Color(0xFF1F2937) : const Color(0xFFE5E7EB);
    final mutedText  = isDark ? const Color(0xFF4B5563) : const Color(0xFF9CA3AF);
    return Row(
      children: [
        ...List.generate(totalSteps, (i) {
          Color color = i < currentStep - 1 ? doneColor : i == currentStep - 1 ? primary : idleColor;
          return Container(width: 28, height: 5, margin: const EdgeInsets.only(right: 6), decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(3)));
        }),
        Text('Step $currentStep of $totalSteps', style: TextStyle(fontSize: 13, color: mutedText)),
      ],
    );
  }
}
