Flutter BMI Calculator

A simple and clean Body Mass Index (BMI) calculator built using Flutter.
This application allows users to enter their weight (kg) and height (feet + inches) and instantly get their BMI value along with a health interpretation.


#Features

Enter Weight in kilograms
Enter Height in feet + inches

Converts height to meters automatically

Calculates BMI accurately

Displays categorized results:
Underweight
Healthy
Overweight

Clean UI with Material Design widgets
![Screenshot 2025-12-01 134442.png](Screenshot%202025-12-01%20134442.png)
![Screenshot 2025-12-01 134543.png](Screenshot%202025-12-01%20134543.png)

$How BMI is Calculated

The formula used:

BMI = weight(kg) / [height(m) × height(m)]

Height entered in feet/inches is converted to:
Total inches

Then to centimeters

Then to meters

Tech Stack
Flutter
Dart

Material Design Components

Project Structure
lib/
└── main.dart

How to Run
Clone the repository:
git clone https://github.com/your-username/bmi-calculator.git

Navigate into project:
cd bmi-calculator
Install dependencies:
flutter pub get
Run the app:
flutter run

Code Overview

The UI is built using:
TextField for user input
ElevatedButton to trigger calculation
setState() for updating results
BMI is computed using user input and displayed dynamically.

Sample Output
You are Healthy
Your BMI is: 22.45

License

This project is open-source and available under the MIT License.