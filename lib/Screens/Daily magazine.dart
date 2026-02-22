import 'package:flutter/material.dart';
import 'package:lingua/constants/app_colors.dart';

class TeaDayScreen extends StatefulWidget {
  const TeaDayScreen({super.key});

  @override
  State<TeaDayScreen> createState() => _TeaDayScreenState();
}

class _TeaDayScreenState extends State<TeaDayScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final double headerHeight = size.height * 0.32;
    final double overlap = size.height * 0.05;
    final double collapsibleHeight = headerHeight - overlap;

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: SafeArea(
          top: true,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            color: Colors.white,
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back, size: 18),
                  onPressed: () => Navigator.pop(context),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
                const Expanded(
                  child: Center(
                    child: Text(
                      "Daily magazine",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
              ],
            ),
          ),
        ),
      ),
      body: Stack(
        children: [
          // تصویر جمع‌شونده در بالا
          ListenableBuilder(
            listenable: _scrollController,
            builder: (context, _) {
              final double offset = _scrollController.hasClients
                  ? _scrollController.offset
                  : 0.0;
              final double effectiveOffset = offset.clamp(
                0.0,
                collapsibleHeight,
              );
              final double shrinkFactor = headerHeight / collapsibleHeight;
              final double currentHeight =
                  (headerHeight - effectiveOffset * shrinkFactor).clamp(
                    0.0,
                    headerHeight,
                  );
              return SizedBox(
                height: currentHeight,
                width: double.infinity,
                child: Image.asset('assets/SVG/tee.png', fit: BoxFit.cover),
              );
            },
          ),
          // محتوای اسکرول‌شونده
          SingleChildScrollView(
            controller: _scrollController,
            physics: const BouncingScrollPhysics(),
            child: Column(
              children: [
                SizedBox(height: headerHeight - overlap),
                Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(24.0),
                      topRight: Radius.circular(24.0),
                    ),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24.0,
                    vertical: 32.0,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'International Tea Day',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: Colors.black87,
                          letterSpacing: 0.5,
                        ),
                      ),
                      SizedBox(height: size.height * 0.01),
                      const Text(
                        'International Tea Day is celebrated every year on May 21st to appreciate one of the most loved and widely consumed drinks in the world — tea. The day was established by the United Nations to highlight the importance of tea in reducing poverty and supporting sustainable agriculture. Millions of people, especially in countries like China, India, Sri Lanka, and Kenya, depend on tea production for their livelihoods.',
                        textAlign: TextAlign.justify,
                        style: TextStyle(
                          fontSize: 10.5,
                          color: Colors.black87,
                          height: 1.6,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      SizedBox(height: size.height * 0.01),
                      const Text(
                        'Tea is not only a beverage but also a symbol of peace, comfort, and connection in many cultures. From traditional Japanese tea ceremonies to British afternoon tea, it plays a unique social and cultural role. Drinking tea brings people together, helps them relax, and offers many health benefits, such as improving focus and providing antioxidants that strengthen the body.',
                        textAlign: TextAlign.justify,
                        style: TextStyle(
                          fontSize: 10.5,
                          color: Colors.black87,
                          height: 1.6,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      SizedBox(height: size.height * 0.01),
                      const Text(
                        'On International Tea Day, people around the world share their love for tea, learn about its history, and promote fair trade to ensure that farmers receive a fair income for their hard work. The celebration also encourages protecting the environment by supporting eco-friendly and organic tea farming. In short, this day reminds us that a simple cup of tea connects people across nations and represents both tradition and sustainability.',
                        textAlign: TextAlign.justify,
                        style: TextStyle(
                          fontSize: 10.5,
                          color: Colors.black87,
                          height: 1.6,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      SizedBox(height: size.height * 0.02),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
