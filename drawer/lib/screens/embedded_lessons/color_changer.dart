import 'dart:math';
import 'package:flutter/material.dart';

// XÓA CLASS NÀY
// class ColorChangerApp extends StatelessWidget {
//   const ColorChangerApp({super.key});
// 
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: const ColorChangerScreen(),
//     );
//   }
// }

class ColorChangerScreen extends StatefulWidget {
  const ColorChangerScreen({super.key});

  @override
  State<ColorChangerScreen> createState() => _ColorChangerScreenState();
}

class _ColorChangerScreenState extends State<ColorChangerScreen> {
  // Danh sách màu kèm tên
  final List<Map<String, dynamic>> colorList = [
    {"color": Colors.red, "name": "Đỏ"},
    {"color": Colors.blue, "name": "Xanh dương"},
    {"color": Colors.green, "name": "Xanh lá"},
    {"color": Colors.yellow, "name": "Vàng"},
    {"color": Colors.orange, "name": "Cam"},
    {"color": Colors.purple, "name": "Tím"},
    {"color": Colors.pink, "name": "Hồng"},
    {"color": Colors.brown, "name": "Nâu"},
  ];

  Color currentColor = Colors.purple;     // màu mặc định
  String currentName = "Tím";             // tên mặc định

  // Hàm đổi màu đúng tên
  void changeColor() {
    final randomItem = colorList[Random().nextInt(colorList.length)];

    setState(() {
      currentColor = randomItem["color"];
      currentName = randomItem["name"];
    });
  }

  // Hàm đặt lại
  void resetColor() {
    setState(() {
      currentColor = Colors.purple;
      currentName = "Tím";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: currentColor,
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: const Text("Ứng dụng Đổi màu nền"),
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
              "Màu hiện tại",
              style: TextStyle(fontSize: 26, color: Colors.white),
            ),
            const SizedBox(height: 10),

            // ✅ TÊN MÀU CHÍNH XÁC
            Text(
              currentName,
              style: const TextStyle(fontSize: 23, color: Colors.white),
            ),

            const SizedBox(height: 30),

            // 2 nút
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: changeColor,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                  ),
                  child: const Text("Đổi màu"),
                ),
                const SizedBox(width: 15),
                ElevatedButton(
                  onPressed: resetColor,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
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