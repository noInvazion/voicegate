import 'package:flutter/material.dart';

class VGButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final bool isLoading;
  final bool isOutlined;
  const VGButton({super.key, required this.label, this.onTap, this.isLoading = false, this.isOutlined = false});

  @override
  Widget build(BuildContext context) {
    final primary   = Theme.of(context).colorScheme.primary;
    final onPrimary = Theme.of(context).colorScheme.onPrimary;
    final surface   = Theme.of(context).colorScheme.surface;
    final isDark    = Theme.of(context).brightness == Brightness.dark;
    final border    = isDark ? const Color(0xFF2A2A35) : const Color(0xFFE5E7EB);
    return GestureDetector(
      onTap: isLoading ? null : onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: double.infinity, height: 56,
        decoration: BoxDecoration(
          color: isOutlined ? surface : primary,
          borderRadius: BorderRadius.circular(14),
          border: isOutlined ? Border.all(color: border) : null,
        ),
        alignment: Alignment.center,
        child: isLoading
            ? SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2.5, color: isOutlined ? primary : onPrimary))
            : Text(label, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: isOutlined ? Theme.of(context).colorScheme.onSurface : onPrimary)),
      ),
    );
  }
}
