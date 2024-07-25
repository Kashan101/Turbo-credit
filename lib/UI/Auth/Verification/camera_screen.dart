import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:turbo_credit/UI/Auth/Verification/PinCodeScreen.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class CameraScreen extends StatefulWidget {
  @override
  _CameraScreenState createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  CameraController? _cameraController;
  Future<void>? _initializeControllerFuture;

  @override
  void initState() {
    super.initState();
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    final cameras = await availableCameras();
    final firstCamera = cameras.first;

    _cameraController = CameraController(
      firstCamera,
      ResolutionPreset.high,
    );

    _initializeControllerFuture = _cameraController?.initialize();
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    super.dispose();
  }

  Widget _buildBackButton(Icon icon) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        height: 40,
        width: 40,
        child: icon,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Color(0xffF5F5F5),
          boxShadow: [
            BoxShadow(
              spreadRadius: 0,
              color: Colors.black45,
              blurRadius: 2,
              offset: Offset(0, 4),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildBackButton(Icon(Icons.arrow_back_sharp)),
                  Text(
                    'Take a front Picture of your ID',
                    style: TextStyle(
                        fontSize: 16, color: ColorConstants.gradientFirstColor),
                  ),
                  SizedBox()
                ],
              ),
            ),
            Expanded(
              child: FutureBuilder<void>(
                future: _initializeControllerFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.done) {
                    return Stack(
                      children: [
                        SizedBox(
                            width: MediaQuery.of(context).size.width,
                            child: CameraPreview(_cameraController!)),
                        Positioned(
                          top: 80,
                          right: 0,
                          left: 0,
                          child: SizedBox(
                            height: 350,
                            child: CustomPaint(
                              painter: CornerArcsPainter(),
                              child: Container(),
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 10,
                          left: MediaQuery.of(context).size.width * .45,
                          child: GestureDetector(
                            onTap: () async {
                              try {
                                await _initializeControllerFuture;
                                final image =
                                    await _cameraController?.takePicture();
                                // Handle the captured image
                              } catch (e) {
                                print(e);
                              }
                            },
                            child: Container(
                                padding: EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: ColorConstants.gradientFirstColor,
                                ),
                                child: Icon(
                                  Icons.camera_alt_outlined,
                                  size: 20,
                                  color: ColorConstants.fieldColor,
                                )),
                          ),
                        ),
                      ],
                    );
                  } else {
                    return Center(child: CircularProgressIndicator());
                  }
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: _buildContinueButton(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContinueButton() {
    return GestureDetector(
      onTap: () {
        Navigator.push(
            context, MaterialPageRoute(builder: (context) => PinCodeScreen()));
      },
      child: Container(
        height: 44,
        width: 150,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          gradient: LinearGradient(
            colors: [
              ColorConstants.gradientFirstColor,
              ColorConstants.gradientSecondColor
            ],
          ),
        ),
        child: Center(
          child: Text(
            "Continue",
            style: TextStyle(
                color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500),
          ),
        ),
      ),
    );
  }
}

class CornerArcsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Color(0xffB9B9B9CC)
      ..strokeWidth = 3.0
      ..style = PaintingStyle.stroke;

    final double arcRadius = 50.0;
    final double margin = 40.0;
    final double extendedLineLength = 50.0;

    final rect = Rect.fromLTWH(
      margin,
      margin,
      size.width - 2 * margin,
      size.height - 2 * margin,
    );

    // Top-left corner arc and lines
    canvas.drawArc(
      Rect.fromCircle(
        center: rect.topLeft.translate(arcRadius, arcRadius),
        radius: arcRadius,
      ),
      -3.14,
      1.57,
      false,
      paint,
    );
    canvas.drawLine(
      rect.topLeft.translate(arcRadius, 0),
      rect.topLeft.translate(arcRadius + extendedLineLength, 0),
      paint,
    );
    canvas.drawLine(
      rect.topLeft.translate(0, arcRadius),
      rect.topLeft.translate(0, arcRadius + extendedLineLength),
      paint,
    );

    // Top-right corner arc and lines
    canvas.drawArc(
      Rect.fromCircle(
        center: rect.topRight.translate(-arcRadius, arcRadius),
        radius: arcRadius,
      ),
      -1.57,
      1.57,
      false,
      paint,
    );
    canvas.drawLine(
      rect.topRight.translate(-arcRadius, 0),
      rect.topRight.translate(-arcRadius - extendedLineLength, 0),
      paint,
    );
    canvas.drawLine(
      rect.topRight.translate(0, arcRadius),
      rect.topRight.translate(0, arcRadius + extendedLineLength),
      paint,
    );

    // Bottom-right corner arc and lines
    canvas.drawArc(
      Rect.fromCircle(
        center: rect.bottomRight.translate(-arcRadius, -arcRadius),
        radius: arcRadius,
      ),
      0.0,
      1.57,
      false,
      paint,
    );
    canvas.drawLine(
      rect.bottomRight.translate(-arcRadius, 0),
      rect.bottomRight.translate(-arcRadius - extendedLineLength, 0),
      paint,
    );
    canvas.drawLine(
      rect.bottomRight.translate(0, -arcRadius),
      rect.bottomRight.translate(0, -arcRadius - extendedLineLength),
      paint,
    );

    // Bottom-left corner arc and lines
    canvas.drawArc(
      Rect.fromCircle(
        center: rect.bottomLeft.translate(arcRadius, -arcRadius),
        radius: arcRadius,
      ),
      1.57,
      1.57,
      false,
      paint,
    );
    canvas.drawLine(
      rect.bottomLeft.translate(arcRadius, 0),
      rect.bottomLeft.translate(arcRadius + extendedLineLength, 0),
      paint,
    );
    canvas.drawLine(
      rect.bottomLeft.translate(0, -arcRadius),
      rect.bottomLeft.translate(0, -arcRadius - extendedLineLength),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
