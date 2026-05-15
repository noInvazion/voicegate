import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/voice/voice_bloc.dart';
import '../../widgets/vg_brand.dart';
import '../../widgets/vg_button.dart';

class VoiceEnrollScreen extends StatefulWidget {
  const VoiceEnrollScreen({super.key});
  @override
  State<VoiceEnrollScreen> createState() => _VoiceEnrollScreenState();
}

class _VoiceEnrollScreenState extends State<VoiceEnrollScreen> with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;
  bool _isRecording = false;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(vsync: this, duration: const Duration(milliseconds: 800));
    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.1).animate(CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut));
    _pulseController.stop();
  }

  @override
  void dispose() { _pulseController.dispose(); super.dispose(); }

  void _startRecording() {
    setState(() => _isRecording = true);
    _pulseController.repeat(reverse: true);
    context.read<VoiceBloc>().add(VoiceRecordingStarted());
  }

  void _stopRecording() {
    setState(() => _isRecording = false);
    _pulseController.stop(); _pulseController.reset();
    context.read<VoiceBloc>().add(VoiceEnrollmentSubmitted('enrolled_audio.wav'));
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primary = Theme.of(context).colorScheme.primary;
    final onPrimary = Theme.of(context).colorScheme.onPrimary;
    final muted = isDark ? const Color(0xFF4B5563) : const Color(0xFF9CA3AF);
    final surface = Theme.of(context).colorScheme.surface;
    final borderColor = isDark ? const Color(0xFF2A2A35) : const Color(0xFFE5E7EB);

    return BlocListener<VoiceBloc, VoiceState>(
      listener: (context, state) {
        if (state is VoiceEnrolled) Navigator.pushReplacementNamed(context, '/wallet', arguments: 'User');
      },
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const VGBrandHeader(),
                const SizedBox(height: 32),
                VGStepIndicator(currentStep: 3, totalSteps: 3),
                const SizedBox(height: 28),
                Text('Enroll your voice', style: Theme.of(context).textTheme.headlineLarge),
                const SizedBox(height: 6),
                Text('Say the passphrase clearly — one-time setup', style: Theme.of(context).textTheme.bodyMedium),
                const SizedBox(height: 28),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
                  decoration: BoxDecoration(color: surface, borderRadius: BorderRadius.circular(12), border: Border.all(color: borderColor)),
                  child: Column(children: [
                    Text('Say this phrase', style: TextStyle(fontSize: 13, color: muted)),
                    const SizedBox(height: 6),
                    Text('"Authorize my payment now"', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, fontStyle: FontStyle.italic, color: Theme.of(context).colorScheme.onSurface)),
                  ]),
                ),
                const SizedBox(height: 40),
                Center(
                  child: BlocBuilder<VoiceBloc, VoiceState>(
                    builder: (context, state) {
                      if (state is VoiceAnalyzing) {
                        return Column(children: [
                          SizedBox(width: 70, height: 70, child: CircularProgressIndicator(color: primary, strokeWidth: 3)),
                          const SizedBox(height: 16),
                          Text('Analyzing voice...', style: TextStyle(fontSize: 14, color: primary)),
                        ]);
                      }
                      return GestureDetector(
                        onLongPressStart: (_) => _startRecording(),
                        onLongPressEnd: (_) => _stopRecording(),
                        child: AnimatedBuilder(
                          animation: _pulseAnimation,
                          builder: (_, child) => Transform.scale(scale: _isRecording ? _pulseAnimation.value : 1.0, child: child),
                          child: Container(
                            width: 84, height: 84,
                            decoration: BoxDecoration(shape: BoxShape.circle, color: primary, boxShadow: [BoxShadow(color: primary.withOpacity(0.2), spreadRadius: _isRecording ? 14 : 10, blurRadius: 0)]),
                            child: Icon(Icons.mic, size: 32, color: onPrimary),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16),
                Center(child: Text(_isRecording ? 'Recording... release when done' : 'Hold to record · Release when done', style: TextStyle(fontSize: 14, color: muted))),
                const Spacer(),
                VGButton(label: 'Skip for now', isOutlined: true, onTap: () => Navigator.pushReplacementNamed(context, '/wallet', arguments: 'User')),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
