import 'package:flutter/material.dart';
import 'package:p4_2306121/quest_widget.dart';
import 'package:p4_2306121/widget/chip_widget.dart';
import 'package:p4_2306121/widget/header_widget.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Membuat data dinamis (list of quests)
    final List<Quest> questList = [
      Quest(title: "Memberi Kekuatan", reward: "mendapatkan kekuatan"),
      Quest(title: "Kalahkan musush", reward: "Mendapatkan 300 Gold"),
      Quest(title: "Recall", reward: "HP bertambah 50"),
    ];

    return MaterialApp(
      title: 'pertempuran',
      // Menghilangkan banner debug di pojok kanan atas (opsional)
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            "pertempuran manusia",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Color.fromARGB(255, 242, 238, 237),
            ),
          ),
          backgroundColor: const Color.fromARGB(255, 139, 139, 140),
        ),
        body: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HeaderWidget(name: "Dzikra", role: "buto ijo", level: 300),
              const Row(
                children: [
                  ChipWidget(label: "HP: 600"),
                  SizedBox(width: 8),
                  ChipWidget(label: "MP: 600"),
                  SizedBox(width: 8),
                  ChipWidget(label: "GOLD: 600"),
                ],
              ),
              const SizedBox(height: 12),
              const Text(
                "Today's Quest",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
              ),
              const SizedBox(height: 12),
              // Menampilkan daftar quest secara dinamis menggunakan ListView
              Expanded(
                child: ListView.builder(
                  itemCount: questList.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12.0),
                      child: QuestWidget(quest: questList[index]),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
