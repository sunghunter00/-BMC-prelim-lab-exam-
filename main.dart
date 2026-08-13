import 'dart:io';

void main() {
  print("   Aliah’s Student Performance Tracker  ");
  
  stdout.write("Enter student name: ");
  String studentName = stdin.readLineSync()!.trim();

  int studentAge;
  while (true) {
    stdout.write("Enter age: ");
    String? ageInput = stdin.readLineSync();
    studentAge = int.tryParse(ageInput ?? '') ?? -1;
    if (studentAge > 0) break;
    print("Oops! Please enter a valid number for age.");
  }

  List<double> allQuizScores = [];
  
  for (int quizNum = 1; quizNum <= 3; quizNum++) {
    while (true) {
      stdout.write("Enter quiz $quizNum: ");
      String? scoreInput = stdin.readLineSync();
      double? scoreValue = double.tryParse(scoreInput ?? '');
      
      if (scoreValue != null && scoreValue >= 0 && scoreValue <= 100) {
        allQuizScores.add(scoreValue);
        break;
      } else {
        print("Invalid input! Please enter a number from 0-100.");
      }
    }
  }

  double finalAverage = getAverageScore(allQuizScores);

  String resultStatus;
  String teacherRemark;
  
  if (finalAverage >= 75) {
    resultStatus = "Passed";
    teacherRemark = "Good job, keep it up!";
  } else {
    resultStatus = "Failed";
    teacherRemark = "Don’t give up! Study harder next time.";
  }

  print("\n RESULT ");
  print("Student: $studentName");
  print("Age: $studentAge");
  print("Average: ${finalAverage.toStringAsFixed(2)}");
  print("Status: $resultStatus");
  print("Remark: $teacherRemark");

}

double getAverageScore(List<double> scoresList) {
  double totalScore = 0;
  for (double score in scoresList) {
    totalScore += score;
  }
  return totalScore / scoresList.length;
}
