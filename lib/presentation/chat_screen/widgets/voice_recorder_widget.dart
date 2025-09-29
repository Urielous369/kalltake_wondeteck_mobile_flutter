import 'dart:math';

import 'package:flutter/material.dart';
import 'package:zpickup_mobile/core/utils/color_constant.dart';

class VoiceRecorderWidget extends StatefulWidget {
  final Function() onCancelRecording;
  final Function() onStopRecording;
  final bool isRecording;

  const VoiceRecorderWidget({
    Key? key,
    required this.onCancelRecording,
    required this.onStopRecording,
    required this.isRecording,
  }) : super(key: key);

  @override
  State<VoiceRecorderWidget> createState() => _VoiceRecorderWidgetState();
}

class _VoiceRecorderWidgetState extends State<VoiceRecorderWidget> with SingleTickerProviderStateMixin {
  late AnimationController _waveformController;
  Duration _recordingDuration = Duration.zero;
  List<double> _amplitudes = List.filled(30, 0.5);
  int _currentAmplitudeIndex = 0;

  @override
  void initState() {
    super.initState();
    _waveformController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 100),
    )..addListener(_updateAmplitudes);

    _startTimer();
    _waveformController.repeat();
  }

  void _updateAmplitudes() {
    if (!mounted) return;
    setState(() {
      _amplitudes[_currentAmplitudeIndex] = 0.2 + Random().nextDouble() * 0.8;
      _currentAmplitudeIndex = (_currentAmplitudeIndex + 1) % _amplitudes.length;
    });
  }

  void _startTimer() {
    Future.delayed(Duration(seconds: 1), () {
      if (mounted && widget.isRecording) {
        setState(() {
          _recordingDuration += Duration(seconds: 1);
        });
        _startTimer();
      }
    });
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return '$minutes:$seconds';
  }

  @override
  void dispose() {
    _waveformController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: ColorConstant.indigo300.withOpacity(0.1),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          IconButton(
            icon: Icon(Icons.delete, color: Colors.red),
            onPressed: widget.onCancelRecording,
          ),
          Expanded(
            child: Row(
              children: [
                Icon(
                  Icons.mic,
                  color: Colors.red,
                  size: 24,
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Container(
                    height: 30,
                    child: CustomPaint(
                      painter: WaveformPainter(
                        amplitudes: _amplitudes,
                        color: Colors.red,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 8),
                Text(
                  _formatDuration(_recordingDuration),
                  style: TextStyle(
                    color: ColorConstant.indigo300,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: Icon(Icons.send, color: ColorConstant.indigo300),
            onPressed: widget.onStopRecording,
          ),
        ],
      ),
    );
  }
}

class WaveformPainter extends CustomPainter {
  final List<double> amplitudes;
  final Color color;

  WaveformPainter({required this.amplitudes, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    final width = size.width;
    final height = size.height;
    final barWidth = width / amplitudes.length;
    final spacing = barWidth * 0.2;

    for (var i = 0; i < amplitudes.length; i++) {
      final x = i * (barWidth + spacing);
      final amplitude = amplitudes[i];
      final barHeight = height * amplitude;
      final y = height / 2;

      canvas.drawLine(
        Offset(x, y - barHeight / 2),
        Offset(x, y + barHeight / 2),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant WaveformPainter oldDelegate) {
    return true;
  }
} 