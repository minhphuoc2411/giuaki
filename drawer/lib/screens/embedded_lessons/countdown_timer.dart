import 'dart:async';
import 'package:flutter/material.dart';

// XÓA CLASS NÀY
// class CountdownApp extends StatelessWidget {
//   const CountdownApp({super.key});
// 
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: const CountdownScreen(),
//     );
//   }
// }

class CountdownScreen extends StatefulWidget {
  const CountdownScreen({super.key});

  @override
  State<CountdownScreen> createState() => _CountdownScreenState();
}

class _CountdownScreenState extends State<CountdownScreen> {
  TextEditingController controller = TextEditingController();
  Timer? timer;
  int remainingSeconds = 0;

  // Format thời gian 01:23
  String formatTime(int seconds) {
    int m = seconds ~/ 60;
    int s = seconds % 60;
    return "${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}";
  }

  // Bắt đầu đếm
  void startTimer() {
    if (controller.text.isEmpty) return;

    remainingSeconds = int.tryParse(controller.text) ?? 0;

    if (remainingSeconds <= 0) return;

    timer?.cancel(); // tránh trùng timer

    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      setState(() {
        if (remainingSeconds > 0) {
          remainingSeconds--;
        } else {
          t.cancel();
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("⏰ Hết thời gian!"),
              duration: Duration(seconds: 2),
            ),
          );
        }
      });
    });

    setState(() {}); // cập nhật UI
  }

  // Dừng timer
  void stopTimer() {
    timer?.cancel();
  }

  // Đặt lại
  void resetTimer() {
    timer?.cancel();
    setState(() {
      remainingSeconds = 0;
      controller.clear();
    });
  }

  @override
  void dispose() {
    timer?.cancel(); // tránh rò rỉ bộ nhớ
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("⏳ Bộ đếm thời gian"),
        backgroundColor: Colors.blue,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Nhập số giây cần đếm:",
              style: TextStyle(fontSize: 20),
            ),

            // Ô nhập số
            SizedBox(
              width: 120,
              child: TextField(
                controller: controller,
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                decoration: const InputDecoration(),
              ),
            ),

            const SizedBox(height: 30),

            // Thời gian hiển thị
            Text(
              formatTime(remainingSeconds),
              style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),

            const SizedBox(height: 30),

            // Hàng nút
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Nút bắt đầu
                ElevatedButton(
                  onPressed: startTimer,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                  ),
                  child: const Text("Bắt đầu"),
                ),
                const SizedBox(width: 15),

                // Nút dừng
                ElevatedButton(
                  onPressed: stopTimer,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey,
                  ),
                  child: const Text("Dừng"),
                ),
                const SizedBox(width: 15),

                // Nút đặt lại
                ElevatedButton(
                  onPressed: resetTimer,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                  ),
                  child: const Text("Đặt lại"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}