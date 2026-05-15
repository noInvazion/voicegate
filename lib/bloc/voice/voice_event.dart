part of 'voice_bloc.dart';

abstract class VoiceEvent {}
class VoiceRecordingStarted extends VoiceEvent {}
class VoiceRecordingStopped extends VoiceEvent { final String audioPath; VoiceRecordingStopped(this.audioPath); }
class VoiceEnrollmentSubmitted extends VoiceEvent { final String audioPath; VoiceEnrollmentSubmitted(this.audioPath); }
class VoiceAuthSubmitted extends VoiceEvent { final String audioPath; VoiceAuthSubmitted(this.audioPath); }
class VoiceReset extends VoiceEvent {}
