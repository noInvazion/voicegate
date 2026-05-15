import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/voice/voice_bloc.dart';

class VerdictScreen extends StatelessWidget {
  const VerdictScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<VoiceBloc, VoiceState>(
      builder: (context, state) {
        if (state is VoiceVerified) return _VerifiedView(state: state);
        if (state is VoiceBlocked) return _BlockedView(state: state);
        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      },
    );
  }
}

class _VerifiedView extends StatelessWidget {
  final VoiceVerified state;
  const _VerifiedView({required this.state});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primary = Theme.of(context).colorScheme.primary;
    final onPrimary = Theme.of(context).colorScheme.onPrimary;
    final surface = Theme.of(context).colorScheme.surface;
    final borderColor = isDark ? const Color(0xFF2A2A35) : const Color(0xFFE5E7EB);
    final muted = isDark ? const Color(0xFF4B5563) : const Color(0xFF6B7280);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 32),
          child: Column(children: [
            const SizedBox(height: 24),
            Container(width: 90, height: 90,
              decoration: BoxDecoration(shape: BoxShape.circle, color: primary.withOpacity(0.07), border: Border.all(color: primary.withOpacity(0.2), width: 2)),
              child: Center(child: Container(width: 68, height: 68, decoration: BoxDecoration(shape: BoxShape.circle, color: primary), child: Icon(Icons.check_rounded, size: 32, color: onPrimary))),
            ),
            const SizedBox(height: 16),
            Text('Voice verified', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: primary)),
            const SizedBox(height: 6),
            Text('Your voice matches your enrolled identity.\nTransfer is cleared.', textAlign: TextAlign.center, style: TextStyle(fontSize: 14, color: muted, height: 1.5)),
            const SizedBox(height: 22),
            Container(
              width: double.infinity, padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(color: surface, borderRadius: BorderRadius.circular(14), border: Border.all(color: borderColor)),
              child: Column(children: [
                _ScoreRow(label: 'Identity match', value: '${state.matchScore.toStringAsFixed(1)}%', primary: primary, muted: muted, progress: state.matchScore / 100, isDark: isDark),
                _ScoreRow(label: 'Prosody natural', value: state.prosodyPass ? '✓ Pass' : '✗ Fail', primary: primary, muted: muted, progress: 0.93, isDark: isDark),
                _ScoreRow(label: 'Breath pattern',  value: state.breathPass  ? '✓ Pass' : '✗ Fail', primary: primary, muted: muted, progress: 0.95, isDark: isDark),
              ]),
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity, padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: isDark ? const Color(0x0A4ADE80) : const Color(0xFFF0FDF4), borderRadius: BorderRadius.circular(12), border: Border.all(color: isDark ? const Color(0x1F4ADE80) : const Color(0xFFBBF7D0))),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Transfer amount', style: TextStyle(fontSize: 12, color: muted)),
                const SizedBox(height: 4),
                Text('₦50,000.00', style: Theme.of(context).textTheme.displayMedium),
                const SizedBox(height: 4),
                Text('To Chidi Nwosu · GTB · 0123456789', style: TextStyle(fontSize: 12, color: muted)),
                const SizedBox(height: 6),
                Row(children: [Icon(Icons.bolt_rounded, size: 13, color: primary), const SizedBox(width: 4), Text('Processed via Squad', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: primary))]),
              ]),
            ),
            const SizedBox(height: 20),
            GestureDetector(
              onTap: () { context.read<VoiceBloc>().add(VoiceReset()); Navigator.pushReplacementNamed(context, '/wallet', arguments: 'User'); },
              child: Container(width: double.infinity, padding: const EdgeInsets.symmetric(vertical: 16), decoration: BoxDecoration(color: primary, borderRadius: BorderRadius.circular(14)), alignment: Alignment.center,
                child: Text('Confirm transfer →', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: onPrimary))),
            ),
          ]),
        ),
      ),
    );
  }
}

class _ScoreRow extends StatelessWidget {
  final String label, value; final Color primary, muted; final double progress; final bool isDark;
  const _ScoreRow({required this.label, required this.value, required this.primary, required this.muted, required this.progress, required this.isDark});

  @override
  Widget build(BuildContext context) => Column(children: [
    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(label, style: TextStyle(fontSize: 12, color: muted)),
      Text(value,  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: primary)),
    ]),
    const SizedBox(height: 6),
    ClipRRect(borderRadius: BorderRadius.circular(2), child: LinearProgressIndicator(value: progress, minHeight: 3, backgroundColor: isDark ? const Color(0xFF1F2937) : const Color(0xFFF3F4F6), valueColor: AlwaysStoppedAnimation<Color>(primary))),
    const SizedBox(height: 12),
  ]);
}

class _BlockedView extends StatelessWidget {
  final VoiceBlocked state;
  const _BlockedView({required this.state});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final error = Theme.of(context).colorScheme.error;
    final surface = Theme.of(context).colorScheme.surface;
    final borderColor = isDark ? const Color(0xFF2A2A35) : const Color(0xFFE5E7EB);
    final muted = isDark ? const Color(0xFF4B5563) : const Color(0xFF6B7280);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 32),
          child: Column(children: [
            const SizedBox(height: 24),
            Container(width: 90, height: 90,
              decoration: BoxDecoration(shape: BoxShape.circle, color: error.withOpacity(0.07), border: Border.all(color: error.withOpacity(0.2), width: 2)),
              child: Center(child: Container(width: 68, height: 68, decoration: BoxDecoration(shape: BoxShape.circle, color: error), child: const Icon(Icons.close_rounded, size: 30, color: Colors.white))),
            ),
            const SizedBox(height: 16),
            Text('Voice blocked', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: error)),
            const SizedBox(height: 6),
            Text('AI detected a synthetic voice.\nThis transfer has been stopped.', textAlign: TextAlign.center, style: TextStyle(fontSize: 14, color: muted, height: 1.5)),
            const SizedBox(height: 22),
            Container(
              width: double.infinity, padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(color: surface, borderRadius: BorderRadius.circular(14), border: Border.all(color: isDark ? const Color(0x33F87171) : const Color(0xFFFECACA))),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Anomalies detected', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: muted)),
                const SizedBox(height: 12),
                ...state.anomalies.map((a) => Padding(padding: const EdgeInsets.only(bottom: 10), child: Row(children: [
                  Container(width: 6, height: 6, margin: const EdgeInsets.only(right: 10), decoration: BoxDecoration(shape: BoxShape.circle, color: error)),
                  Text(a, style: TextStyle(fontSize: 13, color: Theme.of(context).colorScheme.onSurface)),
                ]))),
                Divider(color: isDark ? const Color(0xFF1F2937) : const Color(0xFFF3F4F6), thickness: 0.5),
                const SizedBox(height: 6),
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text('Synthetic confidence', style: TextStyle(fontSize: 12, color: muted)),
                  Text('${state.syntheticConfidence.toStringAsFixed(1)}% fake', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: error)),
                ]),
              ]),
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity, padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: isDark ? const Color(0x0AF87171) : const Color(0xFFFEF2F2), borderRadius: BorderRadius.circular(12), border: Border.all(color: isDark ? const Color(0x1FF87171) : const Color(0xFFFECACA))),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(Icons.warning_amber_rounded, size: 17, color: error),
                const SizedBox(width: 10),
                Expanded(child: Text('Transfer of ₦50,000 was blocked. Squad did not process this payment.', style: TextStyle(fontSize: 13, color: muted, height: 1.5))),
              ]),
            ),
            const SizedBox(height: 20),
            GestureDetector(
              onTap: () {},
              child: Container(width: double.infinity, padding: const EdgeInsets.symmetric(vertical: 15), decoration: BoxDecoration(color: surface, borderRadius: BorderRadius.circular(14), border: Border.all(color: borderColor)), alignment: Alignment.center,
                child: Text('Report this attempt', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Theme.of(context).colorScheme.onSurface))),
            ),
            const SizedBox(height: 12),
            GestureDetector(
              onTap: () { context.read<VoiceBloc>().add(VoiceReset()); Navigator.pushReplacementNamed(context, '/voice-auth'); },
              child: Container(width: double.infinity, padding: const EdgeInsets.symmetric(vertical: 15), decoration: BoxDecoration(color: error, borderRadius: BorderRadius.circular(14)), alignment: Alignment.center,
                child: const Text('Try again', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white))),
            ),
          ]),
        ),
      ),
    );
  }
}
