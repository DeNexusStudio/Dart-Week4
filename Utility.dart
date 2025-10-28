// DART ASSIGNMENT — Utility Application
// Concepts: String Manipulation, Collections, File Handling, Date & Time
// Author: Akanni Oluwafemi Ayobami (DeNexusDewPoint)

import 'dart:io';  // For file handling
import 'dart:convert'; // For UTF-8 encoding if needed

void main() {
  print("=== 🧰 Dart Utility App ===\n");

  // Ask user for input
  stdout.write("Enter a sentence or word: ");
  String? input = stdin.readLineSync();

  if (input == null || input.trim().isEmpty) {
    print("⚠️ No input provided. Exiting program...");
    return;
  }

  // =====================================================
  // 🔤 1. STRING MANIPULATION
  // =====================================================
  print("\n🔤 STRING MANIPULATION RESULTS:");
  String concatenated = input + " — Dart is fun!";
  String reversed = input.split('').reversed.join();
  String upper = input.toUpperCase();
  String lower = input.toLowerCase();

  print("Concatenated: $concatenated");
  print("Reversed: $reversed");
  print("Uppercase: $upper");
  print("Lowercase: $lower");

  // =====================================================
  // 📊 2. COLLECTIONS — List, Set, Map
  // =====================================================
  print("\n📊 COLLECTION EXAMPLES:");

  // List Example
  List<String> words = input.split(' ');
  print("Words List: $words");

  // Set Example (unique characters)
  Set<String> uniqueChars = input.split('').toSet();
  print("Unique Characters: $uniqueChars");

  // Map Example (word and its length)
  Map<String, int> wordLengths = {
    for (var word in words) word: word.length
  };
  print("Word Lengths Map: $wordLengths");

  // =====================================================
  // 📂 3. FILE HANDLING
  // =====================================================
  print("\n📂 FILE HANDLING SECTION:");

  // Create files for input and output
  File inputFile = File('input.txt');
  File outputFile = File('output.txt');

  try {
    // Write user input to input.txt
    inputFile.writeAsStringSync(input);

    // Read from input.txt
    String readData = inputFile.readAsStringSync();
    print("✅ Data read from file: $readData");

    // Write processed results to output.txt
    String outputData = """
=== Dart Utility App Log ===
Original Input: $input
Reversed: $reversed
Uppercase: $upper
Lowercase: $lower
Words List: $words
Word Lengths: $wordLengths
Date Logged: ${DateTime.now()}
""";

    outputFile.writeAsStringSync(outputData, mode: FileMode.write);
    print("✅ Processed data written to output.txt");
  } catch (e) {
    print("❌ File handling error: $e");
  }

  // =====================================================
  // ⏳ 4. DATE & TIME
  // =====================================================
  print("\n⏳ DATE AND TIME SECTION:");

  DateTime now = DateTime.now();
  DateTime future = now.add(Duration(days: 7));

  print("Current Date & Time: $now");
  print("Future Date (7 days later): $future");

  Duration difference = future.difference(now);
  print("Days until future date: ${difference.inDays} days");

  // =====================================================
  // 🗓️ 5. COMBINE ALL — Logging Results
  // =====================================================
  print("\n🗓️ FINAL LOGGING:");

  // Append results to a log file
  File logFile = File('log.txt');
  String logEntry = "[${now.toLocal()}] User Input: '$input' | Words: ${words.length} | Unique Chars: ${uniqueChars.length}\n";
  
  logFile.writeAsStringSync(logEntry, mode: FileMode.append, encoding: utf8);
  print("✅ Log entry saved to log.txt");

  print("\n🎉 Program completed successfully!");
}
