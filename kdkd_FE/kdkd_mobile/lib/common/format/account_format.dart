class StringFormat {
  static String formatAccountNumber(String? accountNumber) {
    if (accountNumber == null || accountNumber.isEmpty) {
      return '';
    }

    if (accountNumber.length == 16) {
      return '${accountNumber.substring(0, 4)}-${accountNumber.substring(4, 6)}-${accountNumber.substring(6)}';
    }

    return accountNumber;
  }
}
