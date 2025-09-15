import 'package:flutter/material.dart';

/// A simple full screen drawing widget.
class FullScreenDrawingBoard extends StatefulWidget {
  const FullScreenDrawingBoard({super.key});

  @override
  State<FullScreenDrawingBoard> createState() => _FullScreenDrawingBoardState();
}

class _FullScreenDrawingBoardState extends State<FullScreenDrawingBoard> {
  final List<Offset?> _points = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: GestureDetector(
        onPanUpdate: (details) {
          setState(() {
            RenderBox renderBox = context.findRenderObject() as RenderBox;
            _points.add(renderBox.globalToLocal(details.globalPosition));
          });
        },
        onPanEnd: (details) => _points.add(null),
        child: CustomPaint(
          painter: _DrawingPainter(_points),
          size: Size.infinite,
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => setState(() => _points.clear()),
        tooltip: 'Clear',
        child: const Icon(Icons.clear),
      ),
    );
  }
}

class _DrawingPainter extends CustomPainter {
  final List<Offset?> points;
  _DrawingPainter(this.points);

  @override
  void paint(Canvas canvas, Size size) {
    final paint =
        Paint()
          ..color = Colors.black
          ..strokeCap = StrokeCap.round
          ..strokeWidth = 4.0;
    for (int i = 0; i < points.length - 1; i++) {
      if (points[i] != null && points[i + 1] != null) {
        canvas.drawLine(points[i]!, points[i + 1]!, paint);
      }
    }
  }

  @override
  bool shouldRepaint(_DrawingPainter oldDelegate) =>
      oldDelegate.points != points;
}
