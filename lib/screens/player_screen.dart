import 'package:club_tv/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';
import 'package:go_router/go_router.dart';

class PlayerScreen extends StatefulWidget {
  final String url;
  final String titulo;

  const PlayerScreen({super.key, required this.url, required this.titulo});

  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> {
  late VideoPlayerController _videoController;
  ChewieController? _chewieController;
  bool _isLoading = true;
  bool _controlsVisible = true;
  bool _isFullscreen = false;
  bool _muted = false;
  double _playbackSpeed = 1.0;

  @override
  void initState() {
    super.initState();
    _inicializarPlayer();
    _esconderControles();
  }

  Future<void> _inicializarPlayer() async {
    _videoController = VideoPlayerController.networkUrl(Uri.parse(widget.url));
    await _videoController.initialize();

    _chewieController = ChewieController(
      videoPlayerController: _videoController,
      autoPlay: true,
      looping: false,
      showControls: true,
      placeholder: Container(
        color: AppTheme.background,
        child: const Center(
          child: CircularProgressIndicator(color: AppTheme.primary),
        ),
      ),
      errorBuilder: (context, error) {
        return Container(
          color: AppTheme.background,
          child: const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.error_outline, color: AppTheme.danger, size: 60),
                SizedBox(height: 16),
                Text(
                  'Erro ao carregar o vídeo',
                  style: TextStyle(color: AppTheme.textPrimary),
                ),
              ],
            ),
          ),
        );
      },
      autoInitialize: true,
    );

    setState(() => _isLoading = false);
  }

  void _esconderControles() {
    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) {
        setState(() => _controlsVisible = false);
      }
    });
  }

  @override
  void dispose() {
    _videoController.dispose();
    _chewieController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: Stack(
        children: [
          // Vídeo
          _isLoading || _chewieController == null
              ? Container(
                  color: AppTheme.background,
                  child: const Center(
                    child: CircularProgressIndicator(color: AppTheme.primary),
                  ),
                )
              : Chewie(
                  controller: _chewieController!,
                ),

          // Sobreposição de controles flutuantes
          Positioned.fill(
            child: AnimatedOpacity(
              opacity: _controlsVisible ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 300),
              child: GestureDetector(
                onTap: () {
                  setState(() => _controlsVisible = !_controlsVisible);
                  _esconderControles();
                },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Top bar
                    const SizedBox(height: 44),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.4),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: IconButton(
                              icon: const Icon(Icons.arrow_back, color: Colors.white),
                              onPressed: () => context.pop(),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.4),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: IconButton(
                              icon: Icon(
                                _isFullscreen
                                    ? Icons.fullscreen_exit
                                    : Icons.fullscreen,
                                color: Colors.white,
                              ),
                              onPressed: () {
                                setState(() => _isFullscreen = !_isFullscreen);
                              },
                            ),
                          ),
                        ],
                      ),
                    ),

                    const Spacer(),

                    // Título do vídeo
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Text(
                        widget.titulo,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Controles inferiores
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Progress bar com controles
                          Row(
                            children: [
                              IconButton(
                                icon: Icon(
                                  _muted ? Icons.volume_off : Icons.volume_up,
                                  color: Colors.white,
                                ),
                                onPressed: () {
                                  setState(() => _muted = !_muted);
                                  _videoController.setVolume(_muted ? 0.0 : 1.0);
                                },
                              ),
                              Expanded(
                                child: VideoProgressIndicator(
                                  _videoController,
                                  allowScrubbing: true,
                                  colors: VideoProgressColors(
                                    playedColor: AppTheme.primary,
                                    bufferedColor: AppTheme.textMuted,
                                    backgroundColor: AppTheme.surface,
                                  ),
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.speed, color: Colors.white),
                                onPressed: () {
                                  setState(() {
                                    _playbackSpeed =
                                        (_playbackSpeed + 0.5) > 2.0 ? 0.5 : _playbackSpeed + 0.5;
                                    _videoController.setPlaybackSpeed(_playbackSpeed);
                                  });
                                },
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.replay_10, color: Colors.white),
                                iconSize: 32,
                                onPressed: () {
                                  final pos = _videoController.value.position;
                                  _videoController.seekTo(pos - const Duration(seconds: 10));
                                },
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  color: AppTheme.primary,
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppTheme.primary.withOpacity(0.5),
                                      blurRadius: 12,
                                      spreadRadius: 2,
                                    ),
                                  ],
                                ),
                                child: IconButton(
                                  icon: Icon(
                                    _videoController.value.isPlaying
                                        ? Icons.pause
                                        : Icons.play_arrow,
                                    color: Colors.black,
                                    size: 32,
                                  ),
                                  onPressed: () {
                                    setState(() {
                                      if (_videoController.value.isPlaying) {
                                        _videoController.pause();
                                      } else {
                                        _videoController.play();
                                      }
                                    });
                                  },
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.forward_10, color: Colors.white),
                                iconSize: 32,
                                onPressed: () {
                                  final pos = _videoController.value.position;
                                  _videoController.seekTo(pos + const Duration(seconds: 10));
                                },
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.4),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              '${_videoController.value.position.inMinutes}:${(_videoController.value.position.inSeconds % 60).toString().padLeft(2, '0')} / ${_videoController.value.duration.inMinutes}:${(_videoController.value.duration.inSeconds % 60).toString().padLeft(2, '0')}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          const SizedBox(height: 24),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
