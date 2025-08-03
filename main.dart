import 'dart:io';
import 'dart:math';

void main() {
  print("🎯 Welcome to the Ultimate CLI Quiz App!");
  stdout.write("Please enter your name: ");
  String? name = stdin.readLineSync();

  print("\nHello $name! 👋");

  do {
    String difficulty = chooseDifficulty();
    runQuiz(name ?? 'Player', difficulty);

    stdout.write("\n🔁 Would you like to try another round? (y/n): ");
  } while ((stdin.readLineSync() ?? '').toLowerCase() == 'y');

  print("\n👋 Thanks for playing! Goodbye!");
  exit(0);
}

String chooseDifficulty() {
  while (true) {
    stdout.write("\n🎚️ Select difficulty level (easy / medium / hard): ");
    String? input = stdin.readLineSync();
    if (input != null) {
      input = input.toLowerCase();
      if (['easy', 'medium', 'hard'].contains(input)) {
        return input;
      }
    }
    print("⚠️ Invalid choice. Please enter 'easy', 'medium', or 'hard'.");
  }
}

void runQuiz(String name, String difficulty) {
  Map<String, List<Map<String, dynamic>>> questionsByDifficulty = {
    'easy': [
      {
        "question": "What does Dart primarily compile to?",
        "options": ["A. Java", "B. C++", "C. JavaScript", "D. Python"],
        "answer": "C"
      },
      {
        "question": "Which keyword is used to declare a constant in Dart?",
        "options": ["A. const", "B. final", "C. static", "D. define"],
        "answer": "A"
      },
      {
        "question": "Which company developed Dart?",
        "options": ["A. Microsoft", "B. Oracle", "C. Facebook", "D. Google"],
        "answer": "D"
      },
    ],
    'medium': [
      {
        "question": "Which symbol is used for string interpolation in Dart?",
        "options": ["A. #", "B. \$", "C. %", "D. &"],
        "answer": "B"
      },
      {
        "question": "Which data type is used to represent text in Dart?",
        "options": ["A. int", "B. bool", "C. String", "D. char"],
        "answer": "C"
      },
      {
        "question": "What function is used to read input from user in Dart?",
        "options": [
          "A. readInput()",
          "B. input.read()",
          "C. stdin.readLineSync()",
          "D. getInput()"
        ],
        "answer": "C"
      },
    ],
    'hard': [
      {
        "question": "What is the default value of uninitialized variables in Dart?",
        "options": ["A. 0", "B. null", "C. undefined", "D. ''"],
        "answer": "B"
      },
      {
        "question": "Which method is used to add an element to a list in Dart?",
        "options": ["A. insert()", "B. push()", "C. add()", "D. append()"],
        "answer": "C"
      },
      {
        "question": "In Dart, what does the '??' operator do?",
        "options": [
          "A. Null-aware assignment",
          "B. Type cast",
          "C. Bitwise OR",
          "D. Logical NOT"
        ],
        "answer": "A"
      },
    ]
  };

  List<Map<String, dynamic>> selectedQuestions =
      List.from(questionsByDifficulty[difficulty]!);
  selectedQuestions.shuffle(Random());

  int score = 0;

  print("\n🎮 Starting '$difficulty' quiz...\n");

  for (int i = 0; i < selectedQuestions.length; i++) {
    var q = selectedQuestions[i];
    print("🔹 Question ${i + 1}: ${q['question']}");
    for (String option in q['options']) {
      print(option);
    }

    stdout.write("👉 Your answer (A/B/C/D): ");
    String? userAnswer = stdin.readLineSync()?.toUpperCase();

    if (userAnswer == q['answer']) {
      print("✅ Correct!\n");
      score++;
    } else {
      print("❌ Wrong! Correct answer was ${q['answer']}\n");
    }
  }

  showResults(name, score, selectedQuestions.length);
}

void showResults(String name, int score, int total) {
  double percent = (score / total) * 100;
  print("\n📢 Quiz Completed, $name!");
  print("🎯 Your Score: $score / $total");
  print("📈 Percentage: ${percent.toStringAsFixed(2)}%");

  if (percent >= 90) {
    print("🏆 Performance: Excellent");
  } else if (percent >= 70) {
    print("👏 Performance: Good");
  } else if (percent >= 50) {
    print("🙂 Performance: Average");
  } else {
    print("😢 Performance: Needs Improvement");
  }
}
