import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:get/get.dart';
import 'dart:math' show min;
import 'package:zpickup_mobile/core/constants/constants.dart';
import 'package:zpickup_mobile/core/utils/color_constant.dart';
import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';

class VoiceMessageWidget extends StatefulWidget {
  final String audioUrl;

  const VoiceMessageWidget({Key? key, required this.audioUrl}) : super(key: key);

  @override
  State<VoiceMessageWidget> createState() => _VoiceMessageWidgetState();
}

class _VoiceMessageWidgetState extends State<VoiceMessageWidget> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool isPlaying = false;
  bool isLoading = true;
  Duration duration = Duration.zero;
  Duration position = Duration.zero;
  String? _localAudioPath;
  bool _isDisposed = false;

  @override
  void initState() {
    super.initState();
    _initAudioPlayer();
  }

  @override
  void dispose() {
    _isDisposed = true;
    _audioPlayer.dispose();
    // Supprimer le fichier audio local s'il existe
    if (_localAudioPath != null) {
      try {
        File(_localAudioPath!).delete();
      } catch (e) {
        print('Error deleting local audio file: $e');
      }
    }
    super.dispose();
  }

  Future<String> _downloadAudio(String url) async {
    try {
      // Vérifier d'abord si l'URL est accessible
      final response = await Dio().head(url);
      if (response.statusCode != 200) {
        throw Exception('Audio file not found (${response.statusCode})');
      }

      final dir = await getApplicationDocumentsDirectory();
      final fileName = url.split('/').last;
      // Convertir .opus en .m4a si nécessaire
      final safeFileName = fileName.endsWith('.opus') 
          ? fileName.replaceAll('.opus', '.m4a')
          : fileName;
      final file = File('${dir.path}/$safeFileName');
      
      if (await file.exists()) {
        print("Using existing audio file: ${file.path}");
        return file.path;
      }

      print("Downloading audio from: $url");
      final downloadResponse = await Dio().download(
        url,
        file.path,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            print("Download progress: ${(received / total * 100).toStringAsFixed(0)}%");
          }
        },
      );

      if (downloadResponse.statusCode == 200) {
        print("Audio downloaded successfully to: ${file.path}");
        return file.path;
      } else {
        throw Exception('Failed to download audio file (${downloadResponse.statusCode})');
      }
    } catch (e) {
      print('Error downloading audio: $e');
      if (e is DioException) {
        if (e.response?.statusCode == 404) {
          throw Exception('Le fichier audio n\'existe pas sur le serveur');
        } else if (e.type == DioExceptionType.connectionTimeout) {
          throw Exception('Impossible de se connecter au serveur');
        } else if (e.type == DioExceptionType.receiveTimeout) {
          throw Exception('Le téléchargement a pris trop de temps');
        }
      }
      throw Exception('Erreur lors du téléchargement de l\'audio: ${e.toString()}');
    }
  }

  void _showError(String message) {
    if (!_isDisposed && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _initAudioPlayer() async {
    if (_isDisposed) return;

    try {
      setState(() {
        isLoading = true;
        duration = Duration.zero;
        position = Duration.zero;
        isPlaying = false;
      });

      // Configuration du volume
      await _audioPlayer.setVolume(1.0);

      // Configuration des listeners
      _audioPlayer.onDurationChanged.listen((newDuration) {
        if (!_isDisposed && mounted) {
          setState(() {
            duration = newDuration;
          });
        }
      });

      _audioPlayer.onPositionChanged.listen((newPosition) {
        if (!_isDisposed && mounted) {
          setState(() {
            position = newPosition;
          });
        }
      });

      _audioPlayer.onPlayerComplete.listen((event) {
        if (!_isDisposed && mounted) {
          setState(() {
            isPlaying = false;
            position = Duration.zero;
          });
        }
      });

      _audioPlayer.onPlayerStateChanged.listen((state) {
        print("Player state changed: $state");
        if (!_isDisposed && mounted) {
          setState(() {
            isPlaying = state == PlayerState.playing;
          });
        }
      });

      // Préparation de l'audio
      String audioUrl = widget.audioUrl;
      if (!audioUrl.startsWith('http')) {
        audioUrl = '$originUrl${audioUrl.startsWith('/') ? audioUrl.substring(1) : audioUrl}';
      }
      print("Loading audio from: $audioUrl");

      // Vérifier si l'URL est valide
      if (!Uri.parse(audioUrl).isAbsolute) {
        throw Exception('URL audio invalide');
      }

      // Télécharger le fichier audio localement
      _localAudioPath = await _downloadAudio(audioUrl);
      print("Local audio path: $_localAudioPath");
      
      if (_isDisposed) return;
      
      // Vérifier si le fichier existe localement
      if (!File(_localAudioPath!).existsSync()) {
        throw Exception('Le fichier audio n\'a pas pu être téléchargé');
      }
      
      // Charger et préparer l'audio
      await _audioPlayer.setSourceUrl(_localAudioPath!);
      
      // Obtenir la durée après le chargement
      final audioDuration = await _audioPlayer.getDuration();
      print("Audio duration: $audioDuration");
      
      if (!_isDisposed && mounted) {
        setState(() {
          duration = audioDuration ?? Duration.zero;
          isLoading = false;
        });
      }
      
      print("Audio loaded successfully");
    } catch (e) {
      print("Error initializing audio player: $e");
      if (!_isDisposed && mounted) {
        setState(() {
          isLoading = false;
        });
      }
      _showError("Impossible de charger l'audio: ${e.toString()}");
    }
  }

  Future<void> _playPause() async {
    if (_isDisposed) return;

    try {
      if (isPlaying) {
        print("Pausing audio");
        await _audioPlayer.pause();
      } else {
        print("Starting audio playback");
        if (position >= duration) {
          await _audioPlayer.seek(Duration.zero);
        }
        
        // Vérifier si le lecteur est déjà initialisé
        if (duration == Duration.zero) {
          await _initAudioPlayer();
        }
        
        await _audioPlayer.resume();
      }
    } catch (e) {
      print("Error playing/pausing audio: $e");
      _showError("Erreur lors de la lecture: ${e.toString()}");
    }
  }

  String formatTime(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return "$minutes:$seconds";
  }

  @override
  Widget build(BuildContext context) {
    final bool sliderEnabled = !isLoading && duration.inSeconds > 0;
    
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: ColorConstant.whiteA700,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Bouton Play/Pause
          IconButton(
            icon: isLoading 
              ? SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(ColorConstant.indigo300),
                  ),
                )
              : Icon(
                  isPlaying 
                    ? Icons.pause_circle_filled 
                    : Icons.play_circle_fill,
                  color: ColorConstant.indigo300,
                  size: 35,
                ),
            onPressed: isLoading ? null : _playPause,
          ),
          
          // Slider pour la progression
          Expanded(
            child: SliderTheme(
              data: SliderThemeData(
                trackHeight: 2.0,
                thumbShape: RoundSliderThumbShape(enabledThumbRadius: 6),
              ),
              child: Slider(
                min: 0,
                max: duration.inSeconds.toDouble(),
                value: min(position.inSeconds.toDouble(), duration.inSeconds.toDouble()),
                onChanged: sliderEnabled ? (value) async {
                  final newPosition = Duration(seconds: value.toInt());
                  await _audioPlayer.seek(newPosition);
                  setState(() {
                    position = newPosition;
                  });
                } : null,
                activeColor: sliderEnabled ? ColorConstant.indigo300 : ColorConstant.indigo300.withOpacity(0.3),
                inactiveColor: ColorConstant.indigo300.withOpacity(0.3),
              ),
            ),
          ),
          
          // Affichage du temps
          Padding(
            padding: EdgeInsets.only(right: 8),
            child: Text(
              sliderEnabled ? formatTime(duration - position) : "00:00",
              style: TextStyle(
                color: sliderEnabled ? ColorConstant.indigo300 : ColorConstant.indigo300.withOpacity(0.5),
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
} 