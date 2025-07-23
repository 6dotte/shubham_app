import 'dart:io';
import 'package:flutter/material.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';
import 'package:shubham_app/generated/assets.dart';
import 'package:shubham_app/utils/global.dart';

class QrScreen extends StatefulWidget {
  final VoidCallback onClose;

  const QrScreen({super.key, required this.onClose});

  @override
  State<QrScreen> createState() => _QrScreenState();
}

class _QrScreenState extends State<QrScreen> {
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
  QRViewController? controller;

  @override
  void reassemble() {
    super.reassemble();
    if (Platform.isAndroid) {
      controller?.pauseCamera();
    }
    controller?.resumeCamera();
  }

  @override
  Widget build(BuildContext context) {
    final double size = screenWidth * 0.6;

    return Stack(
      children: [
        Container(
          color: Colors.black.withOpacity(0.5),
        ),
        Center(
          child: Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: QRView(
                key: qrKey,
                onQRViewCreated: _onQRViewCreated,
              ),
            ),
          ),
        ),
        Center(
          child: SizedBox(
            width: size,
            height: size,
            child: CustomPaint(
              painter: GreenCornerPainter(),
            ),
          ),
        ),
        Positioned(
          top: 20,
          left: 25,
          child: GestureDetector(
            onTap: widget.onClose,
            child: Image.asset(
              Assets.pngBack,
              height: 30,
            ),
          ),
        ),
      ],
    );
  }

  void _onQRViewCreated(QRViewController controller) {
    this.controller = controller;
    controller.scannedDataStream.listen((scanData) {
      controller.pauseCamera();
      /// todo: navigate screen with result data
      Navigator.pop(context, scanData.code);
    });
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }
}

class GreenCornerPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.green
      ..strokeWidth = 8
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    const double cornerLength = 50;
    const double radius = 18;

    Path drawCorner(double x, double y, bool isTop, bool isLeft) {
      final dx = isLeft ? 1 : -1;
      final dy = isTop ? 1 : -1;

      final path = Path();
      path.moveTo(x, y + dy * cornerLength);
      path.lineTo(x, y + dy * radius);
      path.arcToPoint(
        Offset(x + dx * radius, y),
        radius: const Radius.circular(radius),
        clockwise: isLeft == isTop,
      );
      path.lineTo(x + dx * cornerLength, y);
      return path;
    }

    canvas.drawPath(drawCorner(0, 0, true, true), paint); // top-left
    canvas.drawPath(drawCorner(size.width, 0, true, false), paint); // top-right
    canvas.drawPath(
        drawCorner(0, size.height, false, true), paint); // bottom-left
    canvas.drawPath(drawCorner(size.width, size.height, false, false),
        paint); // bottom-right
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
