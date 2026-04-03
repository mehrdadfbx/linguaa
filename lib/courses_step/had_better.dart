import 'dart:async';
import 'package:flutter/material.dart';
import 'package:lingua/constants/app_colors.dart';
import 'package:lingua/courses_step/ApplePage.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:string_similarity/string_similarity.dart';
import 'package:flutter_tts/flutter_tts.dart';

// ✅ new imports
import 'package:lingua/Widget/app_bottom_sheet.dart';
import 'package:lingua/Widget/feedback_sheet.dart';
import 'package:lingua/Widget/app_progress_bar.dart';
import 'package:lingua/Widget/voice_button.dart';

class VocabLearnPage extends StatefulWidget {
  const VocabLearnPage({super.key});

  @override
  State<VocabLearnPage> createState() => _VocabLearnPageState();
}

String cleanText(String text) {
  return text.toLowerCase().replaceAll(RegExp(r'[^\w\s]'), '').trim();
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
  bool _checkExecuted = false;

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
        if ((status == 'done' || status == 'notListening') &&
            _isListening &&
            !_checkExecuted) {
          _recordingTimer?.cancel();
          _checkExecuted = true;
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

    await _speech.stop();

    setState(() {
      _recognizedWords = '';
      _isListening = true;
    });

    await _speech.listen(
      onResult: (result) {
        setState(() {
          _recognizedWords = result.recognizedWords;
        });
      },
      listenFor: const Duration(seconds: 5),
      pauseFor: const Duration(seconds: 2),
      localeId: "en-US",
      partialResults: true,
      cancelOnError: true,
      listenMode: stt.ListenMode.confirmation,
    );
  }

  Future<void> _stopAndCheck() async {
    _recordingTimer?.cancel();

    await _speech.stop();
    if (!mounted) return;

    setState(() => _isListening = false);

    if (_recognizedWords.trim().isEmpty) {
      _showSheet(isError: true, type: 'empty');
      return;
    }

    String user = cleanText(_recognizedWords);

    bool isCorrect = _validAnswers.any((word) {
      String cleanWord = cleanText(word);
      double sim = StringSimilarity.compareTwoStrings(user, cleanWord);
      return user.contains(cleanWord) || sim >= 0.65;
    });

    if (isCorrect) {
      _showSheet(isError: false, type: 'success');
    } else {
      setState(() => _isWrong = true);
      _showSheet(isError: true, type: 'error');
    }
  }

  void _showSheet({required bool isError, required String type}) {
    late String title;
    late String message;
    late Color textColor;
    late Color bgColor;
    late String buttonImage;

    switch (type) {
      case 'empty':
        title = "No speech detected";
        message = "Please try again.";
        textColor = const Color(0xFF777777);
        bgColor = const Color(0xFFF0F0F0);
        buttonImage = 'assets/images/Buttonontinue.png';
        break;
      case 'success':
        title = "Perfect!";
        message = "Your pronunciation is correct.";
        textColor = const Color(0xFF46AF7B);
        bgColor = const Color(0xFFE8F9F1);
        buttonImage = 'assets/images/Buttonontinue.png';
        break;
      default:
        title = "Almost!";
        message = "Please try again.";
        textColor = const Color(0xFFEE544A);
        bgColor = const Color(0xFFFFF0F0);
        buttonImage = 'assets/images/ButtonontinueRed.png';
    }

    AppBottomSheet.show(
      context: context,
      child: FeedbackSheet(
        title: title,
        message: message,
        textColor: textColor,
        bgColor: bgColor,
        buttonImage: buttonImage,
        onAction: isError
            ? () {
                Navigator.pop(context);
                _resetForRetry();
              }
            : () {
                Navigator.pop(context);
                _navigateToNext();
              },
      ),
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

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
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
                      child: const Icon(Icons.close, size: 20),
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Expanded(child: AppProgressBar(progress: 0.25)),
                ],
              ),
            ),

            Expanded(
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
                    child: Image.asset('assets/images/Ant1.png'),
                  ),
                  const SizedBox(height: 10),
                  Text(_correctWord, style: const TextStyle(fontSize: 22)),
                  const SizedBox(height: 8),
                  Text(_phonetic, style: TextStyle(color: Colors.grey[500])),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(bottom: 30),
              child: Column(
                children: [
                  VoiceButton(
                    isListening: _isListening,
                    isWrong: _isWrong,
                    onTap: _recordForFixedDuration,
                  ),
                  const SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: _navigateToNext,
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
