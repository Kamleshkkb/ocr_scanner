class PassbookDetails {
  final String? accountNumber;
  final String? accountHolderName;
  final String? ifscCode;

  PassbookDetails({
    this.accountNumber,
    this.accountHolderName,
    this.ifscCode,
  });

  @override
  String toString() {
    return '''
Account Number: $accountNumber
Account Holder Name: $accountHolderName
IFSC Code: $ifscCode
''';
  }
}
