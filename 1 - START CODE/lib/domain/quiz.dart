import 'dart:io';
import 'package:uuid/uuid.dart';
import 'package:my_first_project/domain/question.dart';
import 'package:my_first_project/domain/submission.dart';
import 'package:my_first_project/domain/player.dart';


var uuid = Uuid();

class Quiz {
  final String id;
  final List<Question> questions;
  final List<Submission> submissions = [];

  Quiz({String? id, required this.questions}) : id = id ?? uuid.v4();

  /// Add a submission for this quiz
  void addSubmission(Submission submission) {
    submissions.add(submission);
  }
  void addPlayer(Player player)
  {
    
  }

  /// Retrieve a question by its ID safely (returns null if not found)
  Question? getQuestionById(String questionId) {
    for (var q in questions) {
      if (q.id == questionId) {
        return q;
      }
    }
    return null;
  }

  /// Convert the quiz object to JSON
  Map<String, dynamic> toJson() => {
        'id': id,
        'questions': questions.map((q) => q.toJson()).toList(),
        'submissions': submissions.map((s) => s.toJson()).toList(),
      };
}
