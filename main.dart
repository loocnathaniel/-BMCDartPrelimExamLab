import 'dart:io';

void main(){
    print("Student Grade Evaluate");
    print("Enter Student Name: ");
    String? studentname = stdin.readLinesync();
    print("Your name is ${studentname}");
    print("");

const double passingGradeThreshold = 60.0;
const double assignmentWeight = 0.2;
const double midtermWeight = 0.3;
const double finalExamWeight = 0.5;

double assignment = 0.0;
double midterm = 0.0;
double examScore = 0.0;

try{
    print("Enter Assignment Score: ");
    assignment = double.parse(stdin.readLinesync()!);

    print("Enter Midterm Score: ");
    midterm = double.parse(stdin.readLinesync()!);

    print("Enter Exam Score: ");
    examScore = double.parse(stdin.readLinesync()!);
}catch (e){
    print("\nPlease Enter Invalid Input");
    }
if (assignment < 0 || assignment > 100 || midterm < 0 || examScore > 100) {
    print("\n Score must between 0 and 100");
}    

double finalGrade = (assignment*assignmentWeight)+(midterm*midtermWeight)+(examScore*finalExamWeight);

print("Student Report");
print("Name: ${studentname}");
print("Assignment: ${assignment}");
print("Midterm: ${midterm}");
print("ExamScore: ${examScore}");
print("FinalGrade: ${finalGrade}");

if (finalGrade >= passingGradeThreshold){
    print("Passed");
}else{
    double needed = passingGradeThreshold - finalGrade;
    print("Failed: ${needed}");
}    
}
