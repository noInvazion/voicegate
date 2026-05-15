part of 'voice_bloc.dart';

abstract class VoiceState {}
class VoiceInitial extends VoiceState {}
class VoiceRecording extends VoiceState {}
class VoiceAnalyzing extends VoiceState {}
class VoiceEnrolled extends VoiceState {}

class VoiceVerified extends VoiceState {
  final double matchScore;
  final bool prosodyPass;
  final bool breathPass;
  VoiceVerified({required this.matchScore, required this.prosodyPass, required this.breathPass});
}

class VoiceBlocked extends VoiceState {
  final List<String> anomalies;
  final double syntheticConfidence;
  VoiceBlocked({required this.anomalies, required this.syntheticConfidence});
}

class VoiceError extends VoiceState { final String message; VoiceError(this.message); }
