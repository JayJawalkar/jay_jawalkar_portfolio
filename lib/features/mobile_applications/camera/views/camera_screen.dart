import 'dart:html' as html;
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:jay_jawalkar/constants/base_app.dart';

class CameraScreen extends StatefulWidget {
  final double frameHeight;
  final double frameAspectRatio;
  final double frameWidth;
  final VoidCallback onBack;

  const CameraScreen({
    super.key,
    required this.frameHeight,
    required this.frameAspectRatio,
    required this.frameWidth,
    required this.onBack,
  });

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  CameraController? _controller;
  List<CameraDescription>? _cameras;
  XFile? _imageFile;
  bool _isCameraInitialized = false;
  bool _isRearCamera = true;
  bool _noCameraFound = false;

  @override
  void initState() {
    super.initState();
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    try {
      _cameras = await availableCameras();
      if (_cameras == null || _cameras!.isEmpty) {
        setState(() => _noCameraFound = true);
        return;
      }

      _controller = CameraController(
        _cameras!.firstWhere(
          (camera) =>
              camera.lensDirection ==
              (_isRearCamera
                  ? CameraLensDirection.back
                  : CameraLensDirection.front),
          orElse: () => _cameras!.first,
        ),
        ResolutionPreset.medium,
        imageFormatGroup: ImageFormatGroup.jpeg,
      );

      await _controller!.initialize();
      setState(() {
        _isCameraInitialized = true;
        _noCameraFound = false;
      });
    } catch (e) {
      setState(() => _noCameraFound = true);
    }
  }

  Future<void> _takePicture() async {
    if (_controller != null && _controller!.value.isInitialized) {
      XFile image = await _controller!.takePicture();
      setState(() => _imageFile = image);

      // Web: Show in new tab
      final bytes = await image.readAsBytes();
      final blob = html.Blob([bytes]);
      final url = html.Url.createObjectUrlFromBlob(blob);
      html.window.open(url, '_blank');
    }
  }

  void _switchCamera() async {
    _isRearCamera = !_isRearCamera;
    await _initializeCamera();
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  Widget _buildCameraPreview() {
    if (_noCameraFound) {
      return const Center(
        child: Text(
          'No camera detected',
          style: TextStyle(color: Colors.white, fontSize: 20),
        ),
      );
    }

    if (!_isCameraInitialized || _controller == null) {
      return const Center(child: CircularProgressIndicator());
    }

    return CameraPreview(_controller!);
  }

  @override
  Widget build(BuildContext context) {
    return BaseAppScreen(
      backButtonColor: Colors.white,
      frameHeight: widget.frameHeight,
      frameWidth: widget.frameWidth,
      frameAspectRatio: widget.frameAspectRatio,
      title: '',
      color: Colors.black,
      onBack: widget.onBack,
      child: Stack(
        children: [
          Positioned.fill(child: _buildCameraPreview()),
          if (!_noCameraFound)
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 24.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    IconButton(
                      icon: const Icon(
                        Icons.flip_camera_ios,
                        color: Colors.white,
                        size: 32,
                      ),
                      onPressed: _switchCamera,
                    ),
                    GestureDetector(
                      onTap: _takePicture,
                      child: Container(
                        width: 70,
                        height: 70,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 4),
                          color: Colors.white.withAlpha(80),
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.photo,
                        color: Colors.white,
                        size: 32,
                      ),
                      onPressed: () {
                        if (_imageFile != null) {
                          final blob = html.Blob([_imageFile]);
                          final url = html.Url.createObjectUrlFromBlob(blob);
                          html.window.open(url, '_blank');
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
