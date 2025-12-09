import 'package:flutter/material.dart';

class FrogScreen extends StatefulWidget {
  const FrogScreen({super.key});

  @override
  State<FrogScreen> createState() => _FrogScreenState();
}

class _FrogScreenState extends State<FrogScreen>
    with AutomaticKeepAliveClientMixin {
  int _counter = 0;

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return Scaffold(
      appBar: AppBar(title: const Text('قورباغه')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('صفحه قورباغه', style: TextStyle(fontSize: 24)),
            const SizedBox(height: 20),
            Text('شمارنده: $_counter', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _counter++;
                });
              },
              child: const Text('افزایش'),
            ),
          ],
        ),
      ),
    );
  }
}
