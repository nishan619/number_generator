
import 'package:flutter/material.dart';
import 'dart:math';

class NumberGeneratorPage extends StatefulWidget {
  const NumberGeneratorPage({super.key});

  @override
  State<NumberGeneratorPage> createState() =>
      _NumberGeneratorPageState();
}

class _NumberGeneratorPageState
    extends State<NumberGeneratorPage> {

  int number1 = 0;
  int number2 = 0;
  int correct = 0;
  int incorrect = 0;
  int attempts = 0;

  String message = "";

  Random random = Random();

  @override
  void initState() {
    super.initState();
    generateNumbers();
  }

  void generateNumbers() {
    number1 = random.nextInt(100) + 1;
    number2 = random.nextInt(100) + 1;

    while (number1 == number2) {
      number2 = random.nextInt(100) + 1;
    }
  }

  void checkAnswer(int selectedNumber, int otherNumber) {
    if (attempts == 10) {
      return;
    }

    setState(() {
      if (selectedNumber > otherNumber) {
        correct++;
        message = "Correct!";
      } else {
        incorrect++;
        message = "Incorrect!";
      }

      attempts++;

      if (attempts == 10) {
        if (correct >= 5) {
          message = "You Win!";
        } else {
          message = "You Lose!";
        }
      } else {
        generateNumbers();
      }
    });
  }

  void restartGame() {
    setState(() {
      correct = 0;
      incorrect = 0;
      attempts = 0;
      message = "";
      generateNumbers();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Number Generator"),
      ),
      body: Container(
        width: double.infinity,
        child: Column(
          children: [
            const SizedBox(height: 40),

            const Text(
              "Choose the Bigger Number",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 50),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(110, 80),
                  ),
                  onPressed: () {
                    checkAnswer(number1, number2);
                  },
                  child: Text(
                    "$number1",
                    style: const TextStyle(fontSize: 24),
                  ),
                ),

                const SizedBox(width: 40),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(110, 80),
                  ),
                  onPressed: () {
                    checkAnswer(number2, number1);
                  },
                  child: Text(
                    "$number2",
                    style: const TextStyle(fontSize: 24),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 50),

            Text(
              message,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              "Correct: $correct",
              style: const TextStyle(fontSize: 18),
            ),

            Text(
              "Incorrect: $incorrect",
              style: const TextStyle(fontSize: 18),
            ),

            Text(
              "Attempts: $attempts / 10",
              style: const TextStyle(fontSize: 18),
            ),

            if (attempts == 10)
              ElevatedButton(
                onPressed: restartGame,
                child: const Text("Play Again"),
              ),
          ],
        ),
      ),
    );
  }
}
