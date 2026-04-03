import 'dart:async';
import 'package:flutter/material.dart';
import 'package:lingua/constants/app_colors.dart';
import 'package:lingua/courses_step/ApplePage.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:string_similarity/string_similarity.dart';
import 'package:flutter_tts/flutter_tts.dart';

class VocabLearnPage extends StatefulWidget {
  const VocabLearnPage({super.key});

  @override
  State<VocabLearnPage> createState() => _VocabLearnPageState();
}

String cleanText(String text) {
  return text
      .toLowerCase()
      .replaceAll(RegExp(r'[^\w\s]'), '') // حذف علائم
      .trim();
}

class _VocabLearnPageState extends State<VocabLearnPage> {
  final stt.SpeechToText _speech = stt.SpeechToText();
  final FlutterTts _tts = FlutterTts();

  bool _isWrong = false;
  bool _speechInitialized = false;
  bool _isListening = false;
  String _recognizedWords = '';

  final String _correctWord = "Pants";
  final List<String> _validAnswers = ["pants", "pant"];
  final String _phonetic = "/ ænt ɪn jʊr pænts /";

  Timer? _recordingTimer;
  bool _checkExecuted = false; // پرچم برای جلوگیری از اجرای چندباره

  @override
  void initState() {
    super.initState();
    _initSpeech();
    _initTts();
  }

  Future<void> _initTts() async {
    await _tts.setLanguage("en-US");
    await _tts.setSpeechRate(0.5);
    await _tts.setPitch(1.0);
  }

  Future<void> _speakWord() async {
    await _tts.stop();
    await _tts.speak(_correctWord);
  }

  Future<void> _initSpeech() async {
    _speechInitialized = await _speech.initialize(
      onError: (err) => debugPrint("Speech error: $err"),
      onStatus: (status) {
        debugPrint("Speech status: $status");
        // وقتی تشخیص صدا تمام می‌شود (کاربر سکوت کرده یا به پایان رسیده)
        if ((status == 'done' || status == 'notListening') &&
            _isListening &&
            !_checkExecuted) {
          _recordingTimer?.cancel(); // تایمر را کنسل کن
          _checkExecuted = true;
          // کمی صبر می‌کنیم تا آخرین نتیجه ثبت شود
          Future.delayed(const Duration(milliseconds: 100), () {
            if (mounted) _stopAndCheck();
          });
        }
      },
    );
    if (mounted) setState(() {});
  }

  Future<void> _recordForFixedDuration() async {
    if (!_speechInitialized) return;
    if (_isListening) return;

    await _speech.stop(); // 🔥 مهم

    setState(() {
      _recognizedWords = '';
      _isListening = true;
    });

    debugPrint("START LISTENING...");

    await _speech.listen(
      onResult: (result) {
        debugPrint("RESULT: ${result.recognizedWords}");

        setState(() {
          _recognizedWords = result.recognizedWords;
        });
      },
      listenFor: const Duration(seconds: 5),
      pauseFor: const Duration(seconds: 2),
      localeId: "en-US",
      partialResults: true,
      cancelOnError: true,
      listenMode: stt.ListenMode.confirmation, // 🔥 مهم
    );
  }

  Future<void> _stopAndCheck() async {
    _recordingTimer?.cancel(); // تایمر را غیرفعال کن

    await _speech.stop();
    if (!mounted) return;

    setState(() => _isListening = false);

    // اگر هیچ کلمه‌ای تشخیص داده نشد
    if (_recognizedWords.trim().isEmpty) {
      _showModalSheet(_buildEmptySheet, isError: true);
      return;
    }

    String user = cleanText(_recognizedWords);

    bool isCorrect = _validAnswers.any((word) {
      String cleanWord = cleanText(word);

      double sim = StringSimilarity.compareTwoStrings(user, cleanWord);

      return user.contains(cleanWord) || sim >= 0.65;
    });

    if (isCorrect) {
      _showModalSheet(_buildSuccessSheet, isError: false);
    } else {
      setState(() => _isWrong = true);
      _showModalSheet(_buildErrorSheet, isError: true);
    }
  }

  void _showModalSheet(
    Widget Function(VoidCallback onAction) sheetBuilder, {
    required bool isError,
  }) {
    showModalBottomSheet(
      context: context,
      isDismissible: false,
      enableDrag: false,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return sheetBuilder(
          isError
              ? () {
                  // در حالت خطا: بستن شیت و ریست کردن صفحه برای تلاش مجدد
                  Navigator.pop(sheetContext);
                  _resetForRetry();
                }
              : () {
                  // در حالت موفقیت: بستن شیت و رفتن به صفحه بعد
                  Navigator.pop(sheetContext);
                  _navigateToNext();
                },
        );
      },
    );
  }

  void _resetForRetry() {
    setState(() {
      _isWrong = false;
      _recognizedWords = '';
    });
  }

  void _navigateToNext() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const VocabLearnPageApple()),
    );
  }

  // ویجت‌های باتم‌شیت
  Widget _buildEmptySheet(VoidCallback onAction) {
    return _buildSheetBase(
      title: "No speech detected",
      message: "Please try again.",
      textColor: const Color(0xFF777777),
      bgColor: const Color(0xFFF0F0F0),
      buttonImage: 'assets/images/Buttonontinue.png',
      onAction: onAction,
    );
  }

  Widget _buildSuccessSheet(VoidCallback onAction) {
    return _buildSheetBase(
      title: "Perfect!",
      message: "Your pronunciation is correct.",
      textColor: const Color(0xFF46AF7B),
      bgColor: const Color(0xFFE8F9F1),
      buttonImage: 'assets/images/Buttonontinue.png',
      onAction: onAction,
    );
  }

  Widget _buildErrorSheet(VoidCallback onAction) {
    return _buildSheetBase(
      title: "Almost!",
      message: "Please try again.",
      textColor: const Color(0xFFEE544A),
      bgColor: const Color(0xFFFFF0F0),
      buttonImage: 'assets/images/ButtonontinueRed.png',
      onAction: onAction,
    );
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
          padding: const EdgeInsets.fromLTRB(24, 46, 24, 30),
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

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            // هدر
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
                                  final fillWidth =
                                      constraints.maxWidth * progress;
                                  return Stack(
                                    children: [
                                      Container(
                                        width: constraints.maxWidth,
                                        height: double.infinity,
                                        decoration: BoxDecoration(
                                          color: const Color(0xFFFBE4D5),
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                        ),
                                      ),
                                      Container(
                                        width: fillWidth,
                                        height: double.infinity,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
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
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                          child: Stack(
                                            children: [
                                              Positioned(
                                                top: 3,
                                                left: 16,
                                                right: 9,
                                                height: 3,
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    color: Colors.white
                                                        .withOpacity(0.3),
                                                    borderRadius:
                                                        BorderRadius.circular(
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
                                                      color: const Color(
                                                        0xFFFFCCAA,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            10,
                                                          ),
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
                                                  decoration:
                                                      const BoxDecoration(
                                                        color: Color(
                                                          0xFFFFCCAA,
                                                        ),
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
            ),

            const SizedBox(height: 0),

            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: size.width * 0.75,
                      height: size.width * 0.75,
                      decoration: BoxDecoration(
                        color: AppColors.neutral100,
                        borderRadius: BorderRadius.circular(40),
                      ),
                      padding: const EdgeInsets.all(20),
                      child: Center(
                        child: Image.asset(
                          'assets/images/Ant1.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    const SizedBox(height: 0),
                    Text(
                      _correctWord,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Nunito',
                        color: AppColors.neutral500,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _phonetic,
                      style: TextStyle(
                        fontSize: 14,
                        fontFamily: 'Nunito',
                        color: Colors.grey[500],
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(bottom: 30),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  GestureDetector(
                    onTap: _recordForFixedDuration,
                    child: Container(
                      width: 100,
                      padding: const EdgeInsets.all(12),
                      child: _isListening
                          ? Image.asset(
                              'assets/images/ButtonVoiceCorrect.png',
                              fit: BoxFit.cover,
                            )
                          : _isWrong
                          ? Image.asset('assets/images/ButtonVoiceMistake.png')
                          : Image.asset('assets/images/ButtonVoice1.png'),
                    ),
                  ),

                  const SizedBox(height: 30),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const VocabLearnPageApple(),
                          ),
                        ),
                        child: Image.asset(
                          'assets/images/btn_copy.png',
                          height: 65,
                        ),
                      ),
                      const SizedBox(width: 20),
                      GestureDetector(
                        onTap: _speakWord,
                        child: Image.asset(
                          'assets/images/btn_speak.png',
                          height: 65,
                        ),
                      ),
                      const SizedBox(width: 20),
                      Image.asset('assets/images/btn_slow.png', height: 65),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _recordingTimer?.cancel();
    _speech.cancel();
    _tts.stop();
    super.dispose();
  }
}
