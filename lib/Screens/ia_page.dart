import 'package:flutter/material.dart';

class DiamondArchPage extends StatelessWidget {
  const DiamondArchPage({super.key});

  @override
  Widget build(BuildContext context) {
    // MediaQuery for responsive sizing
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    // Responsive diamond size
    final diamondSize = screenWidth * 0.12;
    // Responsive spacing
    final topPadding = MediaQuery.of(context).padding.top + 16;
    final bottomPadding = MediaQuery.of(context).padding.bottom + 24;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1A1A2E), Color(0xFF16213E)],
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              // Main Column to hold Top Row, Image, and Bottom Button
              Column(
                children: [
                  SizedBox(height: topPadding),

                  // Top Row with left and right diamond columns (space between)
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: screenWidth * 0.04,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Left side: Language (top) & Fire count (bottom)
                        Column(
                          children: [
                            DiamondWidget(
                              size: diamondSize,
                              backgroundColor: Colors.white.withOpacity(0.2),
                              borderColor: Colors.white.withOpacity(0.5),
                              child: const Text(
                                'EN',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            DiamondWidget(
                              size: diamondSize,
                              backgroundColor: Colors.white.withOpacity(0.2),
                              borderColor: Colors.white.withOpacity(0.5),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: const [
                                  Icon(
                                    Icons.local_fire_department,
                                    color: Colors.orange,
                                    size: 16,
                                  ),
                                  SizedBox(width: 4),
                                  Text(
                                    '12',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                        // Right side: User icon (top) & Subscription (bottom)
                        Column(
                          children: [
                            DiamondWidget(
                              size: diamondSize,
                              backgroundColor: Colors.white.withOpacity(0.2),
                              borderColor: Colors.white.withOpacity(0.5),
                              child: const Icon(
                                Icons.person,
                                color: Colors.white,
                                size: 24,
                              ),
                            ),
                            const SizedBox(height: 12),
                            DiamondWidget(
                              size: diamondSize,
                              backgroundColor: Colors.white.withOpacity(0.2),
                              borderColor: Colors.white.withOpacity(0.5),
                              child: const Text(
                                'خرید',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // Spacer to push image down
                  const SizedBox(height: 24),

                  // Image with custom parallelogram arch shape
                  Expanded(
                    flex: 3,
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final imageWidth = constraints.maxWidth;
                        final imageHeight = constraints.maxHeight;

                        return Center(
                          child: ClipPath(
                            clipper: ParallelogramArchClipper(
                              archIntensity: imageHeight * 0.08,
                              skewFactor: imageWidth * 0.08,
                            ),
                            child: Container(
                              width: imageWidth * 0.85,
                              height: imageHeight,
                              decoration: BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.3),
                                    blurRadius: 20,
                                    offset: const Offset(0, 10),
                                  ),
                                ],
                              ),
                              child: Image.asset(
                                'assets/placeholder_image.png', // 🔁 Replace with your PNG later
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    color: Colors.grey[800],
                                    child: const Center(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.image,
                                            size: 50,
                                            color: Colors.white54,
                                          ),
                                          SizedBox(height: 8),
                                          Text(
                                            'Your Image Here',
                                            style: TextStyle(
                                              color: Colors.white70,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  // Free Talk button at the bottom of image area
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: bottomPadding),
                    child: ElevatedButton.icon(
                      onPressed: () {
                        // Free Talk action
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Free Talk Clicked!')),
                        );
                      },
                      icon: const Icon(
                        Icons.chat_bubble_outline,
                        color: Colors.white,
                      ),
                      label: const Text(
                        'Free Talk',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF6C63FF),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32,
                          vertical: 14,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        elevation: 8,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Diamond-shaped widget using ClipPath (text/icons remain upright)
class DiamondWidget extends StatelessWidget {
  final double size;
  final Widget child;
  final Color backgroundColor;
  final Color borderColor;
  final double borderWidth;

  const DiamondWidget({
    super.key,
    required this.size,
    required this.child,
    required this.backgroundColor,
    required this.borderColor,
    this.borderWidth = 1.5,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: ClipPath(
        clipper: DiamondClipper(),
        child: Container(
          decoration: BoxDecoration(
            color: backgroundColor,
            border: Border.all(color: borderColor, width: borderWidth),
          ),
          child: Center(child: child),
        ),
      ),
    );
  }
}

// Clipper that creates a perfect diamond (rotated square)
class DiamondClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    final halfWidth = size.width / 2;
    final halfHeight = size.height / 2;

    path.moveTo(halfWidth, 0); // Top
    path.lineTo(size.width, halfHeight); // Right
    path.lineTo(halfWidth, size.height); // Bottom
    path.lineTo(0, halfHeight); // Left
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

// Custom clipper that creates a parallelogram shape with an arch (arc) on top and bottom
// exactly matching the description "قوس متوازی الاضلاع شکل"
class ParallelogramArchClipper extends CustomClipper<Path> {
  final double archIntensity; // Controls the arch height
  final double skewFactor; // Controls the parallelogram skew

  ParallelogramArchClipper({this.archIntensity = 20, this.skewFactor = 20});

  @override
  Path getClip(Size size) {
    final path = Path();
    final width = size.width;
    final height = size.height;

    // Skew offsets for parallelogram effect (top shifts right, bottom shifts left)
    final topSkew = skewFactor;
    final bottomSkew =
        -skewFactor * 0.7; // slight reverse skew for better arch balance

    // Arch control points
    final topArchControlY = -archIntensity; // Upward arch
    final bottomArchControlY = height + archIntensity; // Downward arch

    // Top-left and top-right starting points (with skew)
    final startX = 0 + topSkew;
    final endX = width - topSkew;

    // Bottom points (with reverse skew)
    final bottomStartX = 0 + bottomSkew;
    final bottomEndX = width - bottomSkew;

    // ---- TOP ARCH (curved upward) ----
    path.moveTo(startX, 0);
    // Quadratic bezier for arch: control point at center, Y is negative (upward)
    final topControlX = width / 2;
    path.quadraticBezierTo(topControlX, topArchControlY, endX, 0);

    // ---- RIGHT SLANTED EDGE (parallelogram side) ----
    path.lineTo(bottomEndX, height);

    // ---- BOTTOM ARCH (curved downward like an inverted arch) ----
    final bottomControlX = width / 2;
    path.quadraticBezierTo(
      bottomControlX,
      bottomArchControlY,
      bottomStartX,
      height,
    );

    // ---- LEFT SLANTED EDGE (parallelogram side) ----
    path.close();

    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return true;
  }
}
