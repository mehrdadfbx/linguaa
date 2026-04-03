import 'package:flutter/material.dart';
import 'package:lingua/Courses_screen/courses_screen.dart';
import 'package:lingua/constants/app_colors.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:lingua/courses_step/lessonScreentwo.dart';

class SentenceBuilderPage extends StatefulWidget {
  const SentenceBuilderPage({Key? key}) : super(key: key);

  @override
  _SentenceBuilderPageState createState() => _SentenceBuilderPageState();
}

class _SentenceBuilderPageState extends State<SentenceBuilderPage>
    with TickerProviderStateMixin {
  // لیست کلمات اصلی (ترتیب نمایش در بانک کلمات)
  final List<String> originalWords = [
    'My',
    'dog\'s',
    'rock',
    'is',
    'name',
    '.',
  ];

  // جمله صحیح برای بررسی
  final String correctSentence = "My dog's name is rock .";

  // لیستی برای نگهداری ایندکس کلمات انتخاب شده
  List<int> selectedOrder = [];

  // کلیدها برای پیدا کردن مختصات ویجت‌ها جهت انیمیشن
  final Map<int, GlobalKey> bankKeys = {};
  final Map<int, GlobalKey> selectedKeys = {};

  // متغیرهای مدیریت انیمیشن پرواز
  bool isAnimating = false;
  int? animatingIndex; // ایندکس کلمه‌ای که در حال پروازه
  Offset? flyOffset;
  bool isSelecting = true; // تشخیص اینکه کلمه داره میره بالا یا برمیگرده پایین

  // TTS
  late FlutterTts flutterTts;
  bool isSpeaking = false;

  @override
  void initState() {
    super.initState();
    for (int i = 0; i < originalWords.length; i++) {
      bankKeys[i] = GlobalKey();
      selectedKeys[i] = GlobalKey();
    }

    _initTts();
    speakSentence(); // خواندن خودکار جمله صحیح هنگام ورود به صفحه
  }

  Future<void> _initTts() async {
    flutterTts = FlutterTts();
    await flutterTts.setLanguage("en-US");
    await flutterTts.setPitch(1.0);
    await flutterTts.setSpeechRate(0.95);

    flutterTts.setCompletionHandler(() {
      if (mounted) {
        setState(() => isSpeaking = false);
      }
    });
  }

  Future<void> speakSentence() async {
    if (isSpeaking) {
      await flutterTts.stop();
    }

    setState(() => isSpeaking = true);

    await flutterTts.speak("My dog's name is rock.");
  }

  // تابع اضافه کردن کلمه به لیست انتخاب شده‌ها
  void selectWord(int index) {
    if (isAnimating || selectedOrder.contains(index)) return;

    final RenderBox sourceBox =
        bankKeys[index]!.currentContext!.findRenderObject() as RenderBox;
    final RenderBox? stackBox = context.findRenderObject() as RenderBox?;
    if (stackBox == null) return;

    final Offset localStart = stackBox.globalToLocal(
      sourceBox.localToGlobal(Offset.zero),
    );

    setState(() {
      selectedOrder.add(index);
      animatingIndex = index;
      flyOffset = localStart;
      isSelecting = true;
      isAnimating = true;
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final RenderBox targetBox =
          selectedKeys[index]!.currentContext!.findRenderObject() as RenderBox;
      final Offset localTarget = stackBox.globalToLocal(
        targetBox.localToGlobal(Offset.zero),
      );

      setState(() {
        flyOffset = localTarget;
      });

      Future.delayed(const Duration(milliseconds: 400), () {
        if (mounted) {
          setState(() {
            isAnimating = false;
            animatingIndex = null;
          });
        }
      });
    });
  }

  // تابع برگرداندن کلمه به بانک
  void unselectWord(int index) {
    if (isAnimating || !selectedOrder.contains(index)) return;

    final RenderBox sourceBox =
        selectedKeys[index]!.currentContext!.findRenderObject() as RenderBox;
    final RenderBox? stackBox = context.findRenderObject() as RenderBox?;
    if (stackBox == null) return;

    final Offset localStart = stackBox.globalToLocal(
      sourceBox.localToGlobal(Offset.zero),
    );

    final RenderBox targetBox =
        bankKeys[index]!.currentContext!.findRenderObject() as RenderBox;
    final Offset localTarget = stackBox.globalToLocal(
      targetBox.localToGlobal(Offset.zero),
    );

    setState(() {
      selectedOrder.remove(index);
      animatingIndex = index;
      flyOffset = localStart;
      isSelecting = false;
      isAnimating = true;
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      setState(() {
        flyOffset = localTarget;
      });

      Future.delayed(const Duration(milliseconds: 400), () {
        if (mounted) {
          setState(() {
            isAnimating = false;
            animatingIndex = null;
          });
        }
      });
    });
  }

  // تابع بررسی جواب و نمایش BottomSheet
  void _checkAnswer() {
    String currentSentence = selectedOrder
        .map((i) => originalWords[i])
        .join(" ");

    if (currentSentence.trim() == correctSentence.trim()) {
      showModalBottomSheet(
        context: context,
        backgroundColor: Colors.transparent,
        isScrollControlled: true,
        isDismissible: false,
        builder: (context) => _buildSuccessSheet(() {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const CourseScreen()),
          );
        }),
      );
    } else {
      showModalBottomSheet(
        context: context,
        backgroundColor: Colors.transparent,
        isScrollControlled: true,
        isDismissible: false,
        builder: (context) => _buildErrorSheet(() {
          Navigator.pop(context);
        }),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isCheckActive = selectedOrder.length == originalWords.length;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F8),
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                _buildHeader(context),

                const SizedBox(height: 20),

                // متن راهنما
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: const Text(
                    'Listen to the audio and put the words in order.',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),

                const SizedBox(height: 28),

                // کاراکتر و دکمه‌های صدا (با قابلیت TTS)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(width: 60),
                    Image.asset('assets/images/Happy.png', width: 90),
                    const SizedBox(width: 16),

                    // آیکون صدا با دو حالت
                    GestureDetector(
                      onTap: speakSentence,
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: isSpeaking
                              ? Colors.blue[100]
                              : Colors.blue[50],
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: isSpeaking
                                ? Colors.blue[400]!
                                : Colors.blue[200]!,
                            width: 2,
                          ),
                        ),
                        child: Icon(
                          Icons.volume_up_rounded,
                          color: isSpeaking ? Colors.blue[700] : Colors.blue,
                          size: 24,
                        ),
                      ),
                    ),

                    const SizedBox(width: 12),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.grey[300]!, width: 2),
                      ),
                      child: const Icon(
                        Icons.speed,
                        color: Colors.grey,
                        size: 24,
                      ),
                    ),
                  ],
                ),

                const Spacer(),

                // کلمات انتخاب شده
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 55),
                    child: Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      alignment: WrapAlignment.center,
                      children: selectedOrder.map((index) {
                        bool isHidden = isAnimating && animatingIndex == index;
                        return Opacity(
                          opacity: isHidden ? 0.0 : 1.0,
                          child: GestureDetector(
                            key: selectedKeys[index],
                            onTap: () => unselectWord(index),
                            child: _buildWordChip(originalWords[index], true),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),

                const SizedBox(height: 16),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.0),
                  child: Divider(thickness: 2, color: Color(0xFFE5E5E5)),
                ),
                const SizedBox(height: 16),

                // بانک کلمات - کوچکتر شده
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: const Color(0xFFE5E5E5),
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      alignment: WrapAlignment.center,
                      children: List.generate(originalWords.length, (index) {
                        bool isSelected = selectedOrder.contains(index);
                        bool isHidden = isAnimating && animatingIndex == index;

                        bool showAsEmpty =
                            isSelected || (isHidden && isSelecting);

                        return GestureDetector(
                          key: bankKeys[index],
                          onTap: () {
                            if (!isSelected) selectWord(index);
                          },
                          child: showAsEmpty
                              ? _buildEmptySlot(originalWords[index])
                              : Opacity(
                                  opacity: isHidden && !isSelecting ? 0.0 : 1.0,
                                  child: _buildWordChip(
                                    originalWords[index],
                                    false,
                                  ),
                                ),
                        );
                      }),
                    ),
                  ),
                ),

                const Spacer(),

                // دکمه Check
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: GestureDetector(
                    onTap: () {
                      if (isCheckActive && !isAnimating) {
                        _checkAnswer();
                      }
                    },
                    child: Image.asset(
                      isCheckActive
                          ? 'assets/images/btn_check_active.png'
                          : 'assets/images/btn_check_inactive.png',
                      width: double.infinity,
                      height: 50,
                    ),
                  ),
                ),
              ],
            ),

            if (isAnimating && flyOffset != null && animatingIndex != null)
              AnimatedPositioned(
                duration: const Duration(milliseconds: 400),
                curve: Curves.easeInOutCubic,
                top: flyOffset!.dy,
                left: flyOffset!.dx,
                child: RepaintBoundary(
                  child: _buildWordChip(originalWords[animatingIndex!], true),
                ),
              ),
          ],
        ),
      ),
    );
  }

  // ویجت کلمه - سایز کوچکتر
  Widget _buildWordChip(String text, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFFFF9633) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: isSelected
            ? null
            : Border.all(color: const Color(0xFFE5E5E5), width: 2),
        boxShadow: isSelected
            ? const [BoxShadow(color: Color(0xFFD6731B), offset: Offset(0, 3))]
            : const [BoxShadow(color: Color(0xFFE5E5E5), offset: Offset(0, 3))],
      ),
      child: Text(
        text,
        style: TextStyle(
          color: isSelected ? Colors.white : const Color(0xFF4B4B4B),
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  // جای خالی - سایز کوچکتر
  Widget _buildEmptySlot(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFE5E5E5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.transparent,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  // هدر بالای صفحه (بدون تغییر)
  Widget _buildHeader(BuildContext context) {
    return // هدر
    Padding(
      padding: const EdgeInsets.symmetric(horizontal: 0),
      child: Container(
        padding: const EdgeInsets.only(left: 16, right: 16),
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height * 0.07,
        color: AppColors.neutral0,
        child: Row(
          children: [
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: AppColors.neutral200,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.close,
                  color: AppColors.neutral400,
                  size: 20,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Stack(
                children: [
                  Positioned(
                    top: MediaQuery.of(context).size.height * 0.028,
                    left: MediaQuery.of(context).size.width * 0.003,
                    right: MediaQuery.of(context).size.width * 0.05,
                    child: SizedBox(
                      height: 16,
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          const progress = 0.25;
                          final fillWidth = constraints.maxWidth * progress;
                          return Stack(
                            children: [
                              Container(
                                width: constraints.maxWidth,
                                height: double.infinity,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFBE4D5),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                              Container(
                                width: fillWidth,
                                height: double.infinity,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  gradient: const LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      AppColors.warning500,
                                      AppColors.secondary500,
                                    ],
                                  ),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(20),
                                  child: Stack(
                                    children: [
                                      Positioned(
                                        top: 3,
                                        left: 16,
                                        right: 9,
                                        height: 3,
                                        child: Container(
                                          decoration: BoxDecoration(
                                            color: Colors.white.withOpacity(
                                              0.3,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                          ),
                                        ),
                                      ),
                                      Positioned(
                                        top: 4,
                                        left: 2,
                                        child: Transform.rotate(
                                          angle: -0.5,
                                          child: Container(
                                            width: 7,
                                            height: 4,
                                            decoration: BoxDecoration(
                                              color: const Color(0xFFFFCCAA),
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Positioned(
                                        top: 10,
                                        left: 3.5,
                                        child: Container(
                                          width: 3,
                                          height: 3,
                                          decoration: const BoxDecoration(
                                            color: Color(0xFFFFCCAA),
                                            shape: BoxShape.circle,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==================== Bottom Sheet دقیقاً مثل کد SpeakingLearnPage ====================
  Widget _buildSuccessSheet(VoidCallback onAction) {
    return _buildSheetBase(
      title: "Perfect!",
      message: "Great job! You got it right.",
      textColor: const Color(0xFF46AF7B),
      bgColor: const Color(0xFFE8F9F1),
      buttonImage: 'assets/images/Buttonontinue.png',
      onAction: onAction,
    );
  }

  Widget _buildErrorSheet(VoidCallback onAction) {
    return _buildSheetBaseError(onAction: onAction);
  }

  Widget _buildSheetBase({
    required String title,
    required String message,
    required Color textColor,
    required Color bgColor,
    required String buttonImage,
    required VoidCallback onAction,
  }) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(24, 60, 24, 30),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(30),
              topRight: Radius.circular(30),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: textColor,
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                message,
                style: TextStyle(
                  color: textColor,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 25),
              GestureDetector(
                onTap: onAction,
                child: Image.asset(
                  buttonImage,
                  errorBuilder: (context, error, stackTrace) =>
                      const Row(mainAxisAlignment: MainAxisAlignment.center),
                ),
              ),
            ],
          ),
        ),
        Positioned(
          top: -40,
          left: 24,
          child: Image.asset(
            'assets/images/avatar.png',
            width: 80,
            height: 80,
            errorBuilder: (context, error, stackTrace) =>
                const CircleAvatar(radius: 40, child: Icon(Icons.face)),
          ),
        ),
      ],
    );
  }

  // نسخه مخصوص Error برای نمایش جمله صحیح (دقیقاً استایل SpeakingLearnPage)
  Widget _buildSheetBaseError({required VoidCallback onAction}) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(24, 60, 24, 30),
          decoration: BoxDecoration(
            color: const Color(0xFFFFF0F0),
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(30),
              topRight: Radius.circular(30),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Almost!",
                style: const TextStyle(
                  color: Color(0xFFEE544A),
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "The correct sentence is:",
                style: TextStyle(
                  color: Color(0xFFEE544A),
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                correctSentence,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFEE544A),
                ),
              ),
              const SizedBox(height: 25),
              GestureDetector(
                onTap: onAction,
                child: Image.asset(
                  'assets/images/ButtonontinueRed.png',
                  errorBuilder: (context, error, stackTrace) =>
                      const Row(mainAxisAlignment: MainAxisAlignment.center),
                ),
              ),
            ],
          ),
        ),
        Positioned(
          top: -40,
          left: 24,
          child: Image.asset(
            'assets/images/avatar.png',
            width: 80,
            height: 80,
            errorBuilder: (context, error, stackTrace) =>
                const CircleAvatar(radius: 40, child: Icon(Icons.face)),
          ),
        ),
      ],
    );
  }
}
