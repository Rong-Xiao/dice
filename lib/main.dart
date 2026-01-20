import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  var _diceIndex1 = 0;
  var _diceIndex2 = 0;
  final Map<int, String> diceImages = {
    1: 'assets/one.png',
    2: 'assets/two.png',
    3: 'assets/three.png',
    4: 'assets/four.png',
    5: 'assets/five.png',
    6: 'assets/six.png',
  };

  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        //title: const Text('Dice Roller'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        // 2. 設定裝飾屬性
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/background.png'), // 你的背景圖片路徑
            fit: BoxFit.cover, // 💡 關鍵：確保背景圖填滿整個螢幕
            colorFilter: ColorFilter.mode(
              Colors.white.withValues(alpha: 0.2), // 加上 80% 的白色遮罩
              BlendMode.lighten,
            ),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              'The dice total : ${sum(_diceIndex1, _diceIndex2).toString()}',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.pinkAccent,
              ),
            ),
            Row(
              mainAxisAlignment: .center,
              children: [
                ShowDiceImages(diceImages: diceImages, diceIndex: _diceIndex1),
                ShowDiceImages(diceImages: diceImages, diceIndex: _diceIndex2),
              ],
            ),
            ElevatedButton.icon(
              onPressed: () {
                setState(() {
                  _diceIndex1 = Random().nextInt(6);
                  _diceIndex2 = Random().nextInt(6);
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amberAccent,
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                textStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              label: Text('Start'),
              icon: Icon(Icons.casino),
            ),
          ],
        ),
      ),
    );
  }
}

class ShowDiceImages extends StatelessWidget {
  const ShowDiceImages({
    super.key,
    required Map<int, String> diceImages,
    required int diceIndex,
  }) : _diceImages = diceImages,
       _diceIndex = diceIndex;

  final Map<int, String> _diceImages;
  final int _diceIndex;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Image.asset(
        _diceImages[_diceIndex + 1] ?? 'assets/one.png', // 使用 ?? 提供預設值防止報錯
        width: 100,
        height: 100,
      ),
    );
  }
}

int sum(int a, int b) {
  return (a + 1) + (b + 1);
}
