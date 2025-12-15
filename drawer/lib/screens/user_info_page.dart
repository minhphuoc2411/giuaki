import 'package:flutter/material.dart';

class UserInfoPage extends StatelessWidget {
  final Map<String, dynamic> user;

  const UserInfoPage({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text("Thông tin người dùng"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              CircleAvatar(
                radius: 50,
                backgroundImage: NetworkImage(
                  user["image"] ?? "https://i.pravatar.cc/300",
                ),
              ),
              const SizedBox(height: 15),

              Text(
                "${user['firstName'] ?? ''} ${user['lastName'] ?? ''}",
                style: const TextStyle(
                    fontSize: 22, fontWeight: FontWeight.bold),
              ),
              Text(user["email"] ?? ""),

              const SizedBox(height: 20),

              // BỎ HIỂN THỊ TOKEN
              // Chỉ hiển thị thông tin cơ bản
              infoRow("Username", user["username"]?.toString() ?? ""),
              infoRow("ID", user["id"]?.toString() ?? ""),
              infoRow("Gender", user["gender"]?.toString() ?? ""),
              infoRow("Email", user["email"]?.toString() ?? ""),
              
              // BỎ NÚT QUAY LẠI ĐĂNG NHẬP
              // Người dùng có thể bấm nút back trên AppBar
            ],
          ),
        ),
      ),
    );
  }

  Widget infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            child: Text("$label: ", 
                style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}