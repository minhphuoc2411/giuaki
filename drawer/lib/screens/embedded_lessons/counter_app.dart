import 'package:flutter/material.dart';

// XÓA CLASS NÀY
// class CounterApp extends StatelessWidget {
//   const CounterApp({super.key});
// 
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: const CounterScreen(),
//     );
//   }
// }

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  int count = 0;

  // Hàm đổi màu chữ theo giá trị
  Color getTextColor() {
    if (count > 0) return Colors.green;
    if (count < 0) return Colors.red;
    return Colors.black; // count == 0
  }

  void increase() {
    setState(() {
      count++;
    });
  }

  void decrease() {
    setState(() {
      count--;
    });
  }

  void reset() {
    setState(() {
      count = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ứng dụng Đếm Số"),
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
              "Giá trị hiện tại:",
              style: TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 10),

            // ✅ Giá trị hiển thị + đổi màu theo yêu cầu
            Text(
              "$count",
              style: TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: getTextColor(),
              ),
            ),

            const SizedBox(height: 30),

            // ✅ Hàng nút (Giảm - Đặt lại - Tăng)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Nút Giảm
                ElevatedButton(
                  onPressed: decrease,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                  ),
                  child: const Text("Giảm"),
                ),
                const SizedBox(width: 15),

                // Nút Đặt lại
                ElevatedButton(
                  onPressed: reset,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[700],
                  ),
                  child: const Text("Đặt lại"),
                ),
                const SizedBox(width: 15),

                // Nút Tăng
                ElevatedButton(
                  onPressed: increase,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                  ),
                  child: const Text("Tăng"),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}