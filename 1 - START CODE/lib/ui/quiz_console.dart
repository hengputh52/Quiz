import 'dart:io';
import 'package:my_first_project/domain/answer.dart';
import 'package:my_first_project/domain/submission.dart';
import '../domain/quiz.dart';

class QuizConsole {
  final Quiz quiz;

  QuizConsole({required this.quiz});

  void startQuiz() {
    print('--- Welcome to the Quiz ---\n');

    while (true) {
      stdout.write('Enter your name (or press Enter to quit): ');
      String? nameInput = stdin.readLineSync();

      // Exit condition
      if (nameInput == null || nameInput.isEmpty) {
        print('\nExiting quiz... Goodbye!');
        break;
      }

      // Create a new player
      //Player player = Player(name: nameInput.trim());
      List<Answer> answers = [];

      print('\n--- Starting quiz for ${nameInput} ---\n');

      // Go through each question
      for (var question in quiz.questions) {
        print('Question: ${question.title} - ${question.point}');
        print('Choices: ${question.choices}');
        stdout.write('Your answer: ');
        String? userInput = stdin.readLineSync();

        if (userInput != null && userInput.isNotEmpty) {
          answers.add(Answer(
            questionId: question.id,
            answerChoice: userInput.trim(),
          ));
        } else {
          print('No answer entered. Skipping question.\n');
        }
      }

      // Create a submission
      Submission submission = Submission(
        playerName: nameInput,
        quizId: quiz.id,
        answers: answers,
      );

      // Calculate score
      int totalPoints = submission.calculateScore(quiz.questions);
      int percentage = submission.calculateScoreInPercentage(quiz.questions);
      submission.score = totalPoints;

 
      quiz.addSubmission(submission);

      print('\n--- Quiz Finished for ${submission.playerName} ---');
      print('Total Points: $totalPoints');
      print('Score: $percentage% correct\n');
    }

    // Display all results
    print('\n--- Final Player Summary ---');
    for (var sub in quiz.submissions) {
      print('Player Name: ${sub.playerName} | Total Score: ${sub.score}');
    }

    print('\nThank you for playing!');
  }
}
