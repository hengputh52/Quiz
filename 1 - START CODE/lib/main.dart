import 'package:my_first_project/data/quiz_repository.dart';
import 'ui/quiz_console.dart';

void main() {
  final repo = QuizRepository('quiz_data.json', 'submission.json');
  final quiz = repo.readQuizWithSubmissions();

  final console = QuizConsole(quiz: quiz);
  console.startQuiz();


  repo.writeSubmissions(quiz);

}
