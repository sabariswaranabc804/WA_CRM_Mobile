import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';
import 'package:wa_crm_mobile/core/constants/app_colors.dart';
import 'package:wa_crm_mobile/core/constants/app_spacing.dart';

/// WhatsApp-style inline voice note recording bar with timer, amplitude waveform,
/// cancel button, and send button.
class VoiceRecorderBar extends StatefulWidget {
  final ValueChanged<String> onRecorded;
  final VoidCallback onCancel;
  final ValueChanged<String>? onError;

  const VoiceRecorderBar({
    super.key,
    required this.onRecorded,
    required this.onCancel,
    this.onError,
  });

  @override
  State<VoiceRecorderBar> createState() => _VoiceRecorderBarState();
}

class _VoiceRecorderBarState extends State<VoiceRecorderBar> {
  final AudioRecorder _recorder = AudioRecorder();
  Timer? _timer;
  Timer? _ampTimer;
  Duration _elapsed = Duration.zero;
  final List<double> _bars = List<double>.filled(20, 0.18, growable: true);
  String? _outputPath;
  bool _started = false;
  bool _finishing = false;

  @override
  void initState() {
    super.initState();
    _startRecording();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _ampTimer?.cancel();
    _recorder.dispose();
    super.dispose();
  }

  Future<void> _startRecording() async {
    try {
      final hasPerm = await _recorder.hasPermission();
      if (!hasPerm) {
        if (mounted) {
          widget.onError?.call('Microphone permission is required to record voice notes.');
          widget.onCancel();
        }
        return;
      }

      final tempDir = await getTemporaryDirectory();
      final path =
          '${tempDir.path}${Platform.pathSeparator}voice_note_${DateTime.now().millisecondsSinceEpoch}.m4a';
      _outputPath = path;

      await _recorder.start(
        const RecordConfig(
          encoder: AudioEncoder.aacLc,
          bitRate: 64000,
          sampleRate: 44100,
        ),
        path: path,
      );

      if (!mounted) return;
      setState(() => _started = true);

      _timer = Timer.periodic(const Duration(seconds: 1), (_) {
        if (mounted) {
          setState(() => _elapsed += const Duration(seconds: 1));
        }
      });

      _ampTimer = Timer.periodic(const Duration(milliseconds: 90), (_) async {
        if (!_started || _finishing) return;
        try {
          final amp = await _recorder.getAmplitude();
          // Normalize decibels (-55 dBFS .. 0 dBFS) to 0.15 .. 1.0
          final norm = ((amp.current + 55.0) / 55.0).clamp(0.15, 1.0);
          if (mounted) {
            setState(() {
              _bars.removeAt(0);
              _bars.add(norm);
            });
          }
        } catch (_) {}
      });
    } catch (e) {
      if (mounted) {
        widget.onError?.call('Unable to start microphone: $e');
        widget.onCancel();
      }
    }
  }

  Future<void> _cancelRecording() async {
    if (_finishing) return;
    _finishing = true;
    _timer?.cancel();
    _ampTimer?.cancel();
    try {
      await _recorder.cancel();
      if (_outputPath != null) {
        final f = File(_outputPath!);
        if (f.existsSync()) f.deleteSync();
      }
    } catch (_) {}
    if (mounted) widget.onCancel();
  }

  Future<void> _stopAndSend() async {
    if (!_started || _finishing) return;
    _finishing = true;
    _timer?.cancel();
    _ampTimer?.cancel();

    try {
      final path = await _recorder.stop() ?? _outputPath;
      if (!mounted) return;

      if (path == null || path.isEmpty || !File(path).existsSync()) {
        widget.onError?.call('Recording failed — audio file not saved.');
        widget.onCancel();
        return;
      }

      if (_elapsed.inMilliseconds < 500 && File(path).lengthSync() < 1024) {
        widget.onError?.call('Hold or speak slightly longer to send a voice note.');
        File(path).deleteSync();
        widget.onCancel();
        return;
      }

      widget.onRecorded(path);
    } catch (e) {
      if (mounted) {
        widget.onError?.call('Failed to save recording: $e');
        widget.onCancel();
      }
    }
  }

  String _formatElapsed(Duration d) {
    final mins = d.inMinutes.toString().padLeft(1, '0');
    final secs = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$mins:$secs';
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = AppColors.accent(context);

    return Row(
      children: [
        IconButton(
          tooltip: 'Delete recording',
          onPressed: _cancelRecording,
          icon: const Icon(
            Icons.delete_outline_rounded,
            color: AppColors.danger,
            size: 24,
          ),
        ),
        Expanded(
          child: Container(
            height: 44,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            decoration: BoxDecoration(
              color: isDark ? AppColors.gray950 : AppColors.slate100,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppColors.border(context)),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.fiber_manual_record_rounded,
                  color: AppColors.danger,
                  size: 14,
                ),
                const SizedBox(width: 6),
                Text(
                  _formatElapsed(_elapsed),
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    fontFeatures: [FontFeature.tabularFigures()],
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: _bars.map((v) {
                      return Container(
                        width: 3,
                        height: 6 + (v * 20),
                        decoration: BoxDecoration(
                          color: accent.withValues(alpha: 0.75),
                          borderRadius: BorderRadius.circular(AppRadius.pill),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 6),
        IconButton.filled(
          tooltip: 'Send voice message',
          style: IconButton.styleFrom(
            backgroundColor: accent,
            foregroundColor: Colors.white,
            minimumSize: const Size(44, 44),
          ),
          icon: const Icon(Icons.send_rounded, size: 20),
          onPressed: _started ? _stopAndSend : null,
        ),
      ],
    );
  }
}
