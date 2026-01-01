import 'package:flutter/material.dart';

class StreakPage extends StatefulWidget {
  const StreakPage({super.key});

  @override
  State<StreakPage> createState() => _StreakPageState();
}

class _StreakPageState extends State<StreakPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFB9F4FF),
              Color(0xFFDFFFFF),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Container(
              width: 390,
              height: 828,
              margin: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFB9F4FF),
                borderRadius: BorderRadius.circular(46),
              ),
              child: Stack(
                children: [
                  /// Dotted path
                  Positioned.fill(
                    child: CustomPaint(
                      painter: DottedPathPainter(),
                    ),
                  ),

                  /// Day Circles
                  _dayCircle("Day\n1", Alignment.bottomCenter),
                  _dayCircle("Day\n2", Alignment(0.3, 0.65)),
                  _dayCircle("Day\n3", Alignment(-0.3, 0.5)),
                  _dayCircle("Day\n4", Alignment(0.2, 0.35)),
                  _dayCircle("Day\n5", Alignment(-0.1, 0.2)),
                  _dayCircle("Day\n6", Alignment(0.25, 0.05)),
                  _dayCircle("Day\n7", Alignment(-0.25, -0.1)),
                  _dayCircle("Day\n8", Alignment(0.0, -0.25), active: true),

                  /// Today Topic Card
                  Align(
                    alignment: const Alignment(0.0, -0.05),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0BB8C4),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Text(
                            "Today's Topic",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            "Core Module",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "Core Module",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _dayCircle(String text, Alignment alignment, {bool active = false}) {
    return Align(
      alignment: alignment,
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          color: active ? const Color(0xFF0BB8C4) : const Color(0xFF1ECAD3),
          shape: BoxShape.circle,
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Center(
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ),
      ),
    );
  }
}


class DottedPathPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final path = Path()
      ..moveTo(size.width / 2, size.height * 0.85)
      ..quadraticBezierTo(
          size.width * 0.8, size.height * 0.7, size.width / 2, size.height * 0.55)
      ..quadraticBezierTo(
          size.width * 0.2, size.height * 0.4, size.width / 2, size.height * 0.25)
      ..quadraticBezierTo(
          size.width * 0.8, size.height * 0.1, size.width / 2, size.height * 0.05);

    drawDashedPath(canvas, path, paint);
  }

  void drawDashedPath(Canvas canvas, Path path, Paint paint) {
    const dashWidth = 6.0;
    const dashSpace = 6.0;

    final metrics = path.computeMetrics();
    for (var metric in metrics) {
      double distance = 0;
      while (distance < metric.length) {
        final extractPath = metric.extractPath(
          distance,
          distance + dashWidth,
        );
        canvas.drawPath(extractPath, paint);
        distance += dashWidth + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
