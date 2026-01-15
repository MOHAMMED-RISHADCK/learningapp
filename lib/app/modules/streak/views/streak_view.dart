import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../data/models/streak_model.dart';
import '../controllers/streak_controller.dart';
import 'dart:ui' as ui;

class StreakView extends GetView<StreakController> {
  const StreakView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(StreakController());
    // Using LayoutBuilder to get the size constraints for relative positioning
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => Get.back(),
        ),
      ),
      body: Stack(
        children: [
          // Fixed Background Gradient
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF9FF3FF), Color(0xFF7DE7F3)],
              ),
            ),
          ),
          // Scrollable Content
          SafeArea(
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: SizedBox(
                // Use exact screen height to match fixed layout logic
                height: MediaQuery.of(context).size.height,
                child: Obx(() {
                  if (controller.isLoading.value) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  final data = controller.streakData.value;
                  if (data == null || data.days == null || data.days!.isEmpty) {
                    return const Center(child: Text("No Streak Data"));
                  }

                  final positions = [
                    const Offset(0.5, 0.92), // Day 1
                    const Offset(0.75, 0.80), // Day 2
                    const Offset(0.40, 0.70), // Day 3
                    const Offset(0.30, 0.58), // Day 4
                    const Offset(0.60, 0.48), // Day 5
                    const Offset(0.40, 0.38), // Day 6
                    const Offset(0.25, 0.28), // Day 7
                    const Offset(0.60, 0.18), // Day 8
                  ];

                  final sortedDays = List<Day>.from(data.days!)
                    ..sort(
                      (a, b) => (a.dayNumber ?? 0).compareTo(b.dayNumber ?? 0),
                    );

                  return LayoutBuilder(
                    builder: (context, constraints) {
                      return Stack(
                        children: [
                          // Path Painter (Background)
                          CustomPaint(
                            size: Size(
                              constraints.maxWidth,
                              constraints.maxHeight,
                            ),
                            painter: PathPainter(positions: positions),
                          ),

                          // Render Nodes
                          ...List.generate(sortedDays.length, (index) {
                            if (index >= positions.length)
                              return const SizedBox.shrink(); // Safety
                            final day = sortedDays[index];
                            final pos = positions[index];
                            // Highlight based on current state
                            final isHighlight = day.isCurrent == true;

                            return _dayBubble(
                              context,
                              "Day\n${day.dayNumber}",
                              pos.dx,
                              pos.dy,
                              isHighlight,
                            );
                          }),

                          // Render Popup Card for Current Day
                          Builder(
                            builder: (_) {
                              final currentIndex = sortedDays.indexWhere(
                                (d) => d.isCurrent == true,
                              );
                              if (currentIndex != -1 &&
                                  currentIndex < positions.length) {
                                final pos = positions[currentIndex];
                                final day = sortedDays[currentIndex];

                                return Positioned(
                                  left: constraints.maxWidth * (pos.dx - 0.35),
                                  top: constraints.maxHeight * (pos.dy - 0.15),
                                  child: _todayCard(day),
                                );
                              }
                              return const SizedBox.shrink();
                            },
                          ),
                        ],
                      );
                    },
                  );
                }),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _dayBubble(
    BuildContext context,
    String text,
    double x,
    double y,
    bool highlight,
  ) {
    return Positioned(
      left: MediaQuery.of(context).size.width * x - 45, // -Half Width
      top: MediaQuery.of(context).size.height * y - 60,
      child: Container(
        width: 90,
        height: 60,
        decoration: BoxDecoration(
          color: const Color(0xFF0AA6B4),
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
          border: highlight ? Border.all(color: Colors.white, width: 3) : null,
        ),
        child: Center(
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }

  Widget _todayCard(Day day) {
    return Container(
      width: 220,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF0AA6B4),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Today's Topic",
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 8),
          if (day.topic?.modules != null) ...[
            Text(
              day.topic?.modules?.first.name ?? "Core Module",
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Divider(color: Colors.white30),
            Text(
              day.topic?.modules?.last.name ?? "Advanced Module",
              style: const TextStyle(color: Colors.white, fontSize: 16),
            ),
          ],
        ],
      ),
    );
  }
}

class PathPainter extends CustomPainter {
  final List<Offset> positions;

  PathPainter({required this.positions});

  @override
  void paint(Canvas canvas, Size size) {
    if (positions.isEmpty) return;

    final paint = Paint()
      ..color = Colors.white.withOpacity(0.6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    final path = Path();

    // Scale relative positions to size
    Offset getPoint(int index) {
      return Offset(
        positions[index].dx * size.width,
        positions[index].dy * size.height,
      );
    }

    path.moveTo(getPoint(0).dx, getPoint(0).dy);

    for (int i = 0; i < positions.length - 1; i++) {
      final p1 = getPoint(i);
      final p2 = getPoint(i + 1);

      // Control points
      final c1 = Offset(p1.dx, p1.dy - 50); // Control point 1 up
      final c2 = Offset(p2.dx, p2.dy + 50); // Control point 2 down

      path.cubicTo(c1.dx, c1.dy, c2.dx, c2.dy, p2.dx, p2.dy);
    }

    // Draw Dashed
    ui.PathMetrics pathMetrics = path.computeMetrics();
    for (ui.PathMetric pathMetric in pathMetrics) {
      double distance = 0.0;
      while (distance < pathMetric.length) {
        canvas.drawPath(pathMetric.extractPath(distance, distance + 6), paint);
        distance += 12;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
