// lib/utils/string_utils.dart

class StringUtils {
  static String capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1).toLowerCase();
  }

  static String titleCase(String text) {
    if (text.isEmpty) return text;
    return text.split(' ').map((word) => capitalize(word)).join(' ');
  }

  static String removeAllWhitespace(String text) {
    return text.replaceAll(RegExp(r'\s+'), '');
  }

  static String maskEmail(String email) {
    if (email.isEmpty || !email.contains('@')) return email;
    
    final parts = email.split('@');
    final name = parts[0];
    final domain = parts[1];
    
    if (name.length <= 2) {
      return '${name[0]}***@$domain';
    }
    
    return '${name.substring(0, 2)}***@$domain';
  }

  static String maskPhoneNumber(String phone) {
    if (phone.length <= 4) return phone;
    return '***${phone.substring(phone.length - 4)}';
  }

  static String pluralize(int count, String singular, [String? plural]) {
    plural ??= '${singular}s';
    return count == 1 ? singular : plural;
  }

  static String formatPhoneNumber(String phone) {
    if (phone.length != 10) return phone;
    return '(${phone.substring(0, 3)}) ${phone.substring(3, 6)}-${phone.substring(6)}';
  }

  static String extractFirstLetters(String text) {
    if (text.isEmpty) return '';
    final parts = text.split(' ');
    if (parts.length == 1) return parts[0][0].toUpperCase();
    return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
  }

  static String ellipsis(String text, int maxLength) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength)}...';
  }
}