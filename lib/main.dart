import 'dart:math';
import 'package:flutter/material.dart';

void main() => runApp(const DiceeApp());

class DiceeApp extends StatelessWidget {
  const DiceeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.red,
        appBar: AppBar(
          title: const Text(
            'Dicee',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          backgroundColor: Colors.red.shade900,
        ),
        body: const DicePage(),
      ),
    );
  }
}

// StatefulWidget: có dữ liệu thay đổi (mặt xúc xắc) nên cần State
class DicePage extends StatefulWidget {
  const DicePage({super.key});

  @override
  State<DicePage> createState() => _DicePageState();
}

class _DicePageState extends State<DicePage> {
  int leftDiceNumber = 1;
  int rightDiceNumber = 1;

  void rollDice() {
    // setState báo cho Flutter vẽ lại giao diện với giá trị mới
    setState(() {
      leftDiceNumber = Random().nextInt(6) + 1; // 1..6
      rightDiceNumber = Random().nextInt(6) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: rollDice,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: DiceFace(value: leftDiceNumber),
                  ),
                ),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: rollDice,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: DiceFace(value: rightDiceNumber),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            'Tổng: ${leftDiceNumber + rightDiceNumber}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Chạm vào xúc xắc để tung',
            style: TextStyle(color: Colors.white70, fontSize: 16),
          ),
        ],
      ),
    );
  }
}

// Vẽ mặt xúc xắc bằng code (không cần file ảnh)
class DiceFace extends StatelessWidget {
  final int value;

  const DiceFace({super.key, required this.value});

  // Vị trí các chấm trong lưới 3x3 (0..8) cho từng mặt
  static const Map<int, List<int>> pips = {
    1: [4],
    2: [0, 8],
    3: [0, 4, 8],
    4: [0, 2, 6, 8],
    5: [0, 2, 4, 6, 8],
    6: [0, 2, 3, 5, 6, 8],
  };

  @override
  Widget build(BuildContext context) {
    final active = pips[value]!;
    return AspectRatio(
      aspectRatio: 1,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: const [
            BoxShadow(color: Colors.black38, blurRadius: 8, offset: Offset(2, 4)),
          ],
        ),
        child: GridView.count(
          crossAxisCount: 3,
          physics: const NeverScrollableScrollPhysics(),
          children: List.generate(9, (i) {
            return Center(
              child: active.contains(i)
                  ? Container(
                width: 22,
                height: 22,
                decoration: const BoxDecoration(
                  color: Colors.black87,
                  shape: BoxShape.circle,
                ),
              )
                  : null,
            );
          }),
        ),
      ),
    );
  }
}