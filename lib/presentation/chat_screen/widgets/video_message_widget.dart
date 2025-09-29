import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart'; // Ajoutez cette dépendance à votre pubspec.yaml
import 'package:get/get.dart';
import 'package:zpickup_mobile/core/constants/constants.dart';
import 'package:zpickup_mobile/core/utils/color_constant.dart';
import 'package:path_provider/path_provider.dart';
import 'package:dio/dio.dart' as Dio;

class VideoMessageWidget extends StatefulWidget {
  final String videoUrl;
  final bool isAdmin;

  const VideoMessageWidget({
    Key? key,
    required this.videoUrl,
    required this.isAdmin,
  }) : super(key: key);

  @override
  State<VideoMessageWidget> createState() => _VideoMessageWidgetState();
}

class _VideoMessageWidgetState extends State<VideoMessageWidget> {
  VideoPlayerController? _videoController;
  ChewieController? _chewieController;
  bool _isLoading = true;
  bool _isDisposed = false;
  String _errorMessage = '';
  String? _localVideoPath;

  @override
  void initState() {
    super.initState();
    _initializeVideo();
  }

  @override
  void dispose() {
    _isDisposed = true;
    _chewieController?.dispose();
    _videoController?.dispose();
    if (_localVideoPath != null) {
      try {
        File(_localVideoPath!).delete();
      } catch (e) {
        print("Erreur lors de la suppression du fichier vidéo: $e");
      }
    }
    super.dispose();
  }

  Future<String> _downloadVideo(String url) async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final fileName = url.split('/').last;
      final filePath = '${directory.path}/$fileName';

      final file = File(filePath);
      if (await file.exists()) {
        return filePath;
      }

      final dio = Dio.Dio();
      await dio.download(url, filePath);
      return filePath;
    } catch (e) {
      print("Erreur lors du téléchargement de la vidéo: $e");
      throw Exception("Impossible de télécharger la vidéo");
    }
  }

  void _openFullScreenVideo() {
    if (_chewieController == null) return;

    // Pause la vidéo miniature lorsqu'on l'ouvre en plein écran
    _videoController?.pause();

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => Scaffold(
          backgroundColor: Colors.black,
          appBar: AppBar(
            backgroundColor: Colors.black,
            elevation: 0,
            leading: IconButton(
              icon: Icon(Icons.arrow_back_ios, color: Colors.white),
              onPressed: () {
                // Assurez-vous d'arrêter la lecture de la vidéo lors du retour
                _chewieController?.pause();
                Navigator.of(context).pop();
              },
            ),
          ),
          body: WillPopScope(
            // Gérer le bouton retour physique du téléphone
            onWillPop: () async {
              // Assurez-vous d'arrêter la lecture de la vidéo lors du retour
              _chewieController?.pause();
              return true;
            },
            child: SafeArea(
              child: Chewie(controller: _chewieController!),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _initializeVideo() async {
    try {
      setState(() {
        _isLoading = true;
      });

      String videoUrl = widget.videoUrl;
      if (!videoUrl.startsWith('http')) {
        videoUrl = '$originUrl${videoUrl.startsWith('/') ? videoUrl.substring(1) : videoUrl}';
      }
      print("Téléchargement de la vidéo depuis: $videoUrl");

      _localVideoPath = await _downloadVideo(videoUrl);
      print("Vidéo téléchargée localement: $_localVideoPath");

      if (_isDisposed) return;

      _videoController = VideoPlayerController.file(File(_localVideoPath!));
      await _videoController!.initialize();

      // Afficher la première image de la vidéo (1 seconde)
      await _videoController!.seekTo(Duration(seconds: 1));
      await _videoController!.pause();

      _chewieController = ChewieController(
        videoPlayerController: _videoController!,
        autoPlay: false, // Désactivation de l'autoplay
        looping: false,
        aspectRatio: _videoController!.value.aspectRatio,
        placeholder: Center(
          child: CircularProgressIndicator(
            color: ColorConstant.indigo300,
          ),
        ),
        materialProgressColors: ChewieProgressColors(
          playedColor: ColorConstant.indigo300,
          handleColor: ColorConstant.indigo300,
          backgroundColor: Colors.grey,
          bufferedColor: Colors.grey.shade300,
        ),
        errorBuilder: (context, errorMessage) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Erreur de lecture: $errorMessage',
                  style: TextStyle(color: Colors.red),
                ),
                SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: _initializeVideo,
                  icon: Icon(Icons.refresh),
                  label: Text('Réessayer'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ColorConstant.indigo300,
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
          );
        },
        allowFullScreen: true,
        fullScreenByDefault: false,
        showControls: true,
        allowMuting: true,
        showControlsOnInitialize: false,
      );

      if (_isDisposed) return;

      setState(() {
        _isLoading = false;
      });
    } catch (e) {
      print("Erreur lors de l'initialisation de la vidéo: $e");
      if (!_isDisposed) {
        setState(() {
          _isLoading = false;
          _errorMessage = e.toString();
        });
      }
    }
  }

  Widget _buildVideoThumbnail() {
    if (_videoController == null || _chewieController == null) {
      return Container(
        width: 200,
        height: 200,
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Erreur de chargement: $_errorMessage',
                style: TextStyle(color: Colors.red),
              ),
              SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: _initializeVideo,
                icon: Icon(Icons.refresh),
                label: Text('Réessayer'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorConstant.indigo300,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ),
      );
    }

    // Assurez-vous que la première image de la vidéo est affichée
    if (!_videoController!.value.isInitialized) {
      return Container(
        width: 200,
        height: 200,
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: CircularProgressIndicator(
            color: ColorConstant.indigo300,
          ),
        ),
      );
    }

    return GestureDetector(
      onTap: _openFullScreenVideo,
      child: Container(
        width: 200,
        height: 200,
        decoration: BoxDecoration(
          color: widget.isAdmin ? Colors.grey[300] : ColorConstant.indigo300,
          borderRadius: BorderRadius.circular(12),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Utiliser Center et BoxFit.cover pour une vignette carrée style WhatsApp
              Center(
                child: Container(
                  width: 200,
                  height: 200,
                  child: VideoPlayer(_videoController!),
                ),
              ),
              // Overlay pour le bouton de lecture
              Center(
                child: Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.5),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.play_arrow,
                    size: 48,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Container(
        width: 200,
        height: 200,
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(
          child: CircularProgressIndicator(
            color: ColorConstant.indigo300,
          ),
        ),
      );
    }

    return _buildVideoThumbnail();
  }
}