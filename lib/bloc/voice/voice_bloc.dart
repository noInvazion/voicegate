import 'package:flutter_bloc/flutter_bloc.dart';

part 'voice_event.dart';
part 'voice_state.dart';

class VoiceBloc extends Bloc<VoiceEvent, VoiceState> {
  VoiceBloc() : super(VoiceInitial()) {
    on<VoiceRecordingStarted>((_, emit) => emit(VoiceRecording()));
    on<VoiceRecordingStopped>((_, emit) => emit(VoiceAnalyzing()));
    on<VoiceEnrollmentSubmitted>(_onEnrollment);
    on<VoiceAuthSubmitted>(_onAuth);
    on<VoiceReset>((_, emit) => emit(VoiceInitial()));
  }

  Future<void> _onEnrollment(VoiceEnrollmentSubmitted event, Emitter<VoiceState> emit) async {
    emit(VoiceAnalyzing());
    await Future.delayed(const Duration(seconds: 2));
    emit(VoiceEnrolled());
  }

  Future<void> _onAuth(VoiceAuthSubmitted event, Emitter<VoiceState> emit) async {
    emit(VoiceAnalyzing());
    await Future.delayed(const Duration(seconds: 2));
    // TODO: replace with real model call
    if (event.audioPath.contains('fake')) {
      emit(VoiceBlocked(
        anomalies: ['Unnatural prosody pattern', 'Frequency artifacts found', 'Breath pattern mismatch', 'GAN synthesis fingerprint'],
        syntheticConfidence: 91.2,
      ));
    } else {
      emit(VoiceVerified(matchScore: 97.4, prosodyPass: true, breathPass: true));
    }
  }
}
