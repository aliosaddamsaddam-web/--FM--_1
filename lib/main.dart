import 'package:flutter/material.dart';

void main() {
  runApp(const RadioApp());
}

class RadioApp extends StatelessWidget {
  const RadioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'راديو FM المحلي',
      theme: ThemeData.dark(),
      home: const RadioHome(),
    );
  }
}

class RadioHome extends StatefulWidget {
  const RadioHome({super.key});

  @override
  State<RadioHome> createState() => _RadioHomeState();
}

class _RadioHomeState extends State<RadioHome> {
  double frequency = 90.0;
  bool isPlaying = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101820),
      appBar: AppBar(
        title: const Text('📻 راديو FM المحلي'),
        centerTitle: true,
        backgroundColor: Colors.black,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.radio,
              size: 100,
              color: Colors.orange,
            ),
            const SizedBox(height: 30),
            const Text(
              'التردد الحالي',
              style: TextStyle(fontSize: 22),
            ),
            Text(
              '${frequency.toStringAsFixed(1)} MHz',
              style: const TextStyle(
                fontSize: 42,
                color: Colors.orange,
                fontWeight: FontWeight.bold,
              ),
            ),
            Slider(
              min: 87.5,
              max: 108.0,
              value: frequency,
              onChanged: (value) {
                setState(() {
                  frequency = value;
                });
              },
            ),
            const SizedBox(height: 25),
            ElevatedButton.icon(
              onPressed: () {
                setState(() {
                  isPlaying = !isPlaying;
                });
              },
              icon: Icon(
                isPlaying ? Icons.pause : Icons.play_arrow,
              ),
              label: Text(
                isPlaying ? 'إيقاف' : 'تشغيل الراديو',
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'راديو FM المحلي',
              style: TextStyle(color: Colors.white54),
            ),
          ],
        ),
      ),
    );
  }
}