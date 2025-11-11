import "package:flutter/material.dart";
import "package:laboratory_1/widget/exam_card.dart";
import "../models/exam_model.dart";

class HomePage extends StatelessWidget {
  final String studentIndex;
  HomePage({super.key, required this.studentIndex});

  final List<Exam> exams = [
    Exam(
      courseName: "Structural Programming",
      examDate: DateTime(2026, 1, 10),
      rooms: ["lab3", "215", "Amf Tmf", "138"],
    ),
    Exam(
      courseName: "Object Oriented Programming",
      examDate: DateTime(2026, 1, 12),
      rooms: ["lab3", "105", "138"],
    ),
    Exam(
      courseName: "Discrete Mathematics",
      examDate: DateTime(2026, 1, 8),
      rooms: ["138", "AMF MF"],
    ),
    Exam(
      courseName: "Mobile Information Systems",
      examDate: DateTime(2026, 2, 28),
      rooms: ["215"],
    ),
    Exam(
      courseName: "Calculus",
      examDate: DateTime(2026, 1, 8),
      rooms: ["lab3", "215", "Amf Tmf", "138"],
    ),
    Exam(
      courseName: "Probability and Statistics",
      examDate: DateTime(2026, 1, 5),
      rooms: ["215", "138"],
    ),
    Exam(
      courseName: "Programming Video Games",
      examDate: DateTime(2026, 2, 6),
      rooms: ["138"],
    ),
    Exam(
      courseName: "Human Interaction and Design",
      examDate: DateTime(2025, 6, 12),
      rooms: ["138", "AMF MF"],
    ),
    Exam(
      courseName: "Databases",
      examDate: DateTime(2024, 8, 23),
      rooms: ["AMF MF"],
    ),
    Exam(
      courseName: "Client-Side Programming",
      examDate: DateTime(2026, 4, 12),
      rooms: ["AMF MF", "215", "200A", "200B"],
    ),
    Exam(
      courseName: "Web Programming",
      examDate: DateTime(2025, 1, 30),
      rooms: ["200AB", "200B"],
    ),
  ]..sort((a, b) => a.examDate.compareTo(b.examDate));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Распоред за испити - $studentIndex"),
        centerTitle: true,
      ),

      body: Stack(
        children: [
          ListView.builder(
            padding: const EdgeInsets.only(bottom: 100),
            itemCount: exams.length,
            itemBuilder: (context, index) {
              final exam = exams[index];
              return ExamCard(exam: exam);
            },
          ),

          Positioned(
            left: 16,
            right: 16,
            bottom: 16,
            child: SafeArea(
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Material(
                  elevation: 6,
                  borderRadius: BorderRadius.circular(30),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primary,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.campaign, color: Colors.white),
                        const SizedBox(width: 8),
                        Text(
                          "Имате ${exams.length} испити",
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(width: 12),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
