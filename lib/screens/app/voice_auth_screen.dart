import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/voice/voice_bloc.dart';

class VoiceAuthScreen extends StatefulWidget {
  const VoiceAuthScreen({super.key});
  @override
  State<VoiceAuthScreen> createState() => _VoiceAuthScreenState();
}

class _VoiceAuthScreenState extends State<VoiceAuthScreen> with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;
  bool _isRecording = false;
  final List<double> _waveHeights = List.generate(20, (i) => (sin(i * 0.7) * 0.5 + 0.5) * 40 + 10);

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(vsync: this, duration: const Duration(milliseconds: 700));
    _pulseAnimation  = Tween<double>(begin: 1.0, end: 1.12).animate(CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut));
    _pulseController.stop();
  }

  @override
  void dispose() { _pulseController.dispose(); super.dispose(); }

  void _startRecording() {
    setState(() => _isRecording = true);
    _pulseController.repeat(reverse: true);
    context.read<VoiceBloc>().add(VoiceRecordingStarted());
    _animateWave();
  }

  void _animateWave() {
    if (!_isRecording) return;
    Future.delayed(const Duration(milliseconds: 120), () {
      if (_isRecording && mounted) {
        setState(() { for (int i = 0; i < _waveHeights.length; i++) { _waveHeights[i] = (Random().nextDouble() * 50) + 8; } });
        _animateWave();
      }
    });
  }

  void _stopRecording() {
    setState(() => _isRecording = false);
    _pulseController.stop(); _pulseController.reset();
    context.read<VoiceBloc>().add(VoiceAuthSubmitted('recorded_audio.wav'));
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primary = Theme.of(context).colorScheme.primary;
    final onPrimary = Theme.of(context).colorScheme.onPrimary;
    final surface = Theme.of(context).colorScheme.surface;
    final borderColor = isDark ? const Color(0xFF2A2A35) : const Color(0xFFE5E7EB);
    final muted = isDark ? const Color(0xFF4B5563) : const Color(0xFF9CA3AF);

    return BlocListener<VoiceBloc, VoiceState>(
      listener: (context, state) {
        if (state is VoiceVerified || state is VoiceBlocked) Navigator.pushReplacementNamed(context, '/verdict');
      },
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 32),
            child: Column(children: [
              const Spacer(),
              Text('Speak to authorize', style: Theme.of(context).textTheme.headlineLarge, textAlign: TextAlign.center),
              const SizedBox(height: 6),
              Text('Say your passphrase clearly', style: TextStyle(fontSize: 14, color: muted), textAlign: TextAlign.center),
              const SizedBox(height: 24),
              Container(
                width: double.infinity, height: 68,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(color: isDark ? const Color(0xFF0D1F14) : const Color(0xFFF0FDF4), borderRadius: BorderRadius.circular(12)),
                child: Row(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.center,
                  children: _waveHeights.map((h) => Container(width: 3, height: h, margin: const EdgeInsets.symmetric(horizontal: 1.5), decoration: BoxDecoration(color: primary.withOpacity(_isRecording ? 0.8 : 0.35), borderRadius: BorderRadius.circular(2)))).toList(),
                ),
              ),
              const SizedBox(height: 18),
              Container(
                width: double.infinity, padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                decoration: BoxDecoration(color: surface, borderRadius: BorderRadius.circular(12), border: Border.all(color: borderColor)),
                child: Column(children: [
                  Text('Say this phrase', style: TextStyle(fontSize: 12, color: muted)),
                  const SizedBox(height: 6),
                  Text('"Authorize my payment now"', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500, fontStyle: FontStyle.italic, color: Theme.of(context).colorScheme.onSurface)),
                ]),
              ),
              const SizedBox(height: 32),
              BlocBuilder<VoiceBloc, VoiceState>(
                builder: (context, state) {
                  if (state is VoiceAnalyzing) {
                    return Column(children: [
                      SizedBox(width: 66, height: 66, child: CircularProgressIndicator(color: primary, strokeWidth: 3)),
                      const SizedBox(height: 14),
                      Text('Analyzing voice pattern...', style: TextStyle(fontSize: 14, color: primary)),
                    ]);
                  }
                  return GestureDetector(
                    onLongPressStart: (_) => _startRecording(),
                    onLongPressEnd: (_) => _stopRecording(),
                    child: AnimatedBuilder(
                      animation: _pulseAnimation,
                      builder: (_, child) => Transform.scale(scale: _isRecording ? _pulseAnimation.value : 1.0, child: child),
                      child: Container(
                        width: 90, height: 90,
                        decoration: BoxDecoration(shape: BoxShape.circle, color: primary.withOpacity(0.08), border: Border.all(color: primary.withOpacity(0.25), width: 1.5)),
                        child: Center(child: Container(width: 68, height: 68, decoration: BoxDecoration(shape: BoxShape.circle, color: primary), child: Icon(Icons.mic, size: 28, color: onPrimary))),
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 14),
              Text(_isRecording ? 'Recording... release when done' : 'Hold to record', style: TextStyle(fontSize: 14, color: muted)),
              const Spacer(),
            ]),
          ),
        ),
      ),
    );
  }
}
