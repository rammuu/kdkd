class StringFormat {
  static String formatAccountNumber(String? accountNumber) {
    if (accountNumber == null || accountNumber.isEmpty) {
      return '';
    }

    if (accountNumber.length == 16) {
      return '${accountNumber.substring(0, 4)}-${accountNumber.substring(4, 8)}-${accountNumber.substring(8, 12)}-${accountNumber.substring(12, 16)}';
    }

    return accountNumber;
  }
}
