import 'dart:convert';
import 'dart:io';
import '../domain/quiz.dart';
import '../domain/question.dart';
import '../domain/submission.dart';
import '../domain/answer.dart';


class QuizRepository {
  final String quizFilePath;
  final String submissionsFilePath;

  QuizRepository(this.quizFilePath, this.submissionsFilePath);

  Quiz readQuizWithSubmissions() {
    // --- Load quiz questions ---
    final quizFile = File(quizFilePath);
    if (!quizFile.existsSync()) {
      throw Exception('Quiz data file not found: $quizFilePath');
    }

    final quizContent = quizFile.readAsStringSync();
    final quizData = jsonDecode(quizContent);

    var questionJson = quizData['questions'] as List;
    var questions = questionJson.map((q) {
      return Question(
        id: q['id'],
        title: q['title'],
        choices: List<String>.from(q['choices']),
        goodChoice: q['goodChoice'],
        point: q['point'],
      );
    }).toList();

    var quiz = Quiz(
      id: quizData['id'],
      questions: questions,
    );

    // --- Load old submissions (if file exists) ---
    final submissionFile = File(submissionsFilePath);
    if (submissionFile.existsSync()) {
      final content = submissionFile.readAsStringSync();
      if (content.isNotEmpty) {
        final submissionList = jsonDecode(content) as List;
        for (var s in submissionList) {
          var answers = (s['answers'] as List).map((a) {
            return Answer(
              questionId: a['questionId'],
              answerChoice: a['answerChoice'],
            );
          }).toList();
          

          quiz.addSubmission(
            Submission(
              playerName: s['playerName'],
              quizId: s['quizId'],
              score: s['score'],
              answers: answers,
            ),
          );
        }
      }
    }

    return quiz;
  }

 
  void writeSubmissions(Quiz quiz) {
    final file = File(submissionsFilePath);

    // Read existing submissions first
    List<dynamic> existing = [];
    if (file.existsSync()) {
      final oldContent = file.readAsStringSync();
      if (oldContent.isNotEmpty) {
        existing = jsonDecode(oldContent);
      }
    }

    // Add new ones
    final newOnes = quiz.submissions.map((s) => s.toJson()).toList();
    existing.addAll(newOnes);

    // Write back combined data
    file.writeAsStringSync(jsonEncode(existing), flush: true);
  }
}
