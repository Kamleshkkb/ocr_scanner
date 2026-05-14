import 'package:orc_project/models/cardDetails.dart';
import 'package:orc_project/models/passbookDetails.dart';

class Helper {
  
  static PassbookDetails parsePassbook(String rawText) {
  // Normalize OCR text
  final text = rawText
      .replaceAll('\n', ' ')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();

  /// ----------------------------------------
  /// 1. Extract Account Number
  ///
  /// Supports:
  /// A/C NO: 1234567890
  /// ACCOUNT NUMBER 123456789012
  /// 9-18 digit numbers
  /// ----------------------------------------
  String? accountNumber;

  final accountRegexList = [
    RegExp(
      r'(?:A\/C|AC|ACCOUNT)[\s\-]*(?:NO|NUMBER|#)?[\s:\-]*([0-9]{9,18})',
      caseSensitive: false,
    ),
    RegExp(r'\b([0-9]{9,18})\b'),
  ];

  for (final regex in accountRegexList) {
    final match = regex.firstMatch(text);

    if (match != null) {
      accountNumber = match.group(1);
      break;
    }
  }

  /// ----------------------------------------
  /// 2. Extract IFSC Code
  ///
  /// Format:
  /// SBIN0001234
  /// HDFC0001234
  /// ----------------------------------------
  String? ifscCode;

  final ifscRegex = RegExp(
    r'\b[A-Z]{4}0[A-Z0-9]{6}\b',
    caseSensitive: false,
  );

  final ifscMatch = ifscRegex.firstMatch(text);

  if (ifscMatch != null) {
    ifscCode = ifscMatch.group(0)?.toUpperCase();
  }

  /// ----------------------------------------
  /// 3. Extract Account Holder Name
  ///
  /// Common approach:
  /// - Find uppercase lines
  /// - Ignore bank-related keywords
  /// - Ignore lines containing numbers
  /// ----------------------------------------
  String? holderName;

  final lines = rawText.split('\n');

  const ignoredWords = [
    'BANK',
    'BRANCH',
    'IFSC',
    'ACCOUNT',
    'PASSBOOK',
    'INDIA',
    'STATE',
    'PRIVATE',
    'LIMITED',
    'SAVINGS',
    'CURRENT',
    'NAME',
  ];

  for (final line in lines) {
    final cleanLine = line.trim();

    // Skip short lines
    if (cleanLine.length < 4) continue;

    // Ignore numbers
    if (RegExp(r'\d').hasMatch(cleanLine)) continue;

    // Match uppercase names
    final isUpperCase = RegExp(r'^[A-Z .]+$').hasMatch(cleanLine);

    if (!isUpperCase) continue;

    // Ignore unwanted keywords
    final isIgnored = ignoredWords.any(
      (word) => cleanLine.toUpperCase().contains(word),
    );

    if (isIgnored) continue;

    holderName = cleanLine;
    break;
  }

  return PassbookDetails(
    accountNumber: accountNumber,
    accountHolderName: holderName,
    ifscCode: ifscCode,
  );
}

static CardDetails parseCard(String rawText) {
  // Normalize text
  final text = rawText
      .replaceAll('\n', ' ')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();

  /// -----------------------------
  /// 1. Extract Card Number
  /// Supports:
  /// 1234 5678 9012 3456
  /// 1234567890123456
  /// 1234-5678-9012-3456
  /// -----------------------------
  final cardNumberRegex = RegExp(
    r'((?:\d{4}[- ]?){3}\d{4})',
  );

  String? cardNumber;

  final cardMatch = cardNumberRegex.firstMatch(text);

  if (cardMatch != null) {
    cardNumber = cardMatch.group(0);

    // Remove spaces/hyphens
    cardNumber = cardNumber?.replaceAll(RegExp(r'[- ]'), '');
  }

  /// -----------------------------
  /// 2. Extract Expiry Date
  /// Supports:
  /// 12/25
  /// 12-25
  /// 12/2025
  /// -----------------------------
  final expiryRegex = RegExp(
    r'(0[1-9]|1[0-2])[\/\-](\d{2}|\d{4})',
  );

  String? expiryDate;

  final expiryMatch = expiryRegex.firstMatch(text);

  if (expiryMatch != null) {
    expiryDate = expiryMatch.group(0);
  }

  /// -----------------------------
  /// 3. Extract Card Holder Name
  ///
  /// Common approach:
  /// - Find lines with ALL CAPS
  /// - Ignore keywords
  /// -----------------------------
  final lines = rawText.split('\n');

  String? cardHolderName;

  const ignoredWords = [
    'VISA',
    'MASTERCARD',
    'VALID',
    'THRU',
    'CARD',
    'BANK',
    'DEBIT',
    'CREDIT',
    'PLATINUM',
    'RUPAY',
  ];

  for (final line in lines) {
    final cleanLine = line.trim();

    // Skip short lines
    if (cleanLine.length < 5) continue;

    // Ignore lines containing numbers
    if (RegExp(r'\d').hasMatch(cleanLine)) continue;

    // Check uppercase style name
    final isUpperCaseName = RegExp(r'^[A-Z ]+$').hasMatch(cleanLine);

    if (!isUpperCaseName) continue;

    // Ignore keywords
    final isIgnored = ignoredWords.any(
      (word) => cleanLine.contains(word),
    );

    if (isIgnored) continue;

    cardHolderName = cleanLine;
    break;
  }
  bool isValid= isValidCard(cardNumber??"");
  print("Card is ${isValid? "Valid":"Not valid"}");
  return CardDetails(
    cardNumber: cardNumber,
    validDate: expiryDate,
    cardHolderName: cardHolderName,
  );
}

static bool isValidCard(String cardNumber){
  // Remove spaces and hyphens
  final cleaned = cardNumber.replaceAll(RegExp(r'[\s-]'), '');

  // Check only digits
  if (!RegExp(r'^\d+$').hasMatch(cleaned)) {
    return false;
  }

  int sum = 0;
  bool shouldDouble = false;

  // Traverse from right to left
  for (int i = cleaned.length - 1; i >= 0; i--) {
    int digit = int.parse(cleaned[i]);

    if (shouldDouble) {
      digit *= 2;

      // If result > 9, subtract 9
      if (digit > 9) {
        digit -= 9;
      }
    }

    sum += digit;

    // Toggle
    shouldDouble = !shouldDouble;
  }

  // Valid if divisible by 10
  return sum % 10 == 0;
}

static String maskNumber(String number) {
    if (number.length <= 4) return number;

    final lastFour = number.substring(number.length - 4);

    return "XXXX XXXX XXXX $lastFour";
  }
}