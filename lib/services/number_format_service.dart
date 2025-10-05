import 'package:intl/intl.dart';

enum NumberFormatType {
  standard,
  indian,
  international,
  compact,
}

class NumberFormatService {
  static final NumberFormat _standardFormat = NumberFormat('#,##0.00');
  static final NumberFormat _indianFormat = NumberFormat('#,##,##0.00', 'en_IN');
  static final NumberFormat _compactFormat = NumberFormat.compact();
  static final NumberFormat _millionFormat = NumberFormat('#,##0.00');

  static String formatAmount(double amount, NumberFormatType formatType) {
    switch (formatType) {
      case NumberFormatType.standard:
        return _standardFormat.format(amount);
      
      case NumberFormatType.indian:
        return _formatIndianStyle(amount);
      
      case NumberFormatType.international:
        return _formatInternationalStyle(amount);
      
      case NumberFormatType.compact:
        return _compactFormat.format(amount);
    }
  }

  static String _formatIndianStyle(double amount) {
    if (amount >= 10000000) {
      return '${_standardFormat.format(amount / 10000000)} Cr';
    } else if (amount >= 100000) {
      return '${_standardFormat.format(amount / 100000)} L';
    } else if (amount >= 1000) {
      return '${_standardFormat.format(amount / 1000)} K';
    } else {
      return _standardFormat.format(amount);
    }
  }

  static String _formatInternationalStyle(double amount) {
    if (amount >= 1000000000) {
      return '${_millionFormat.format(amount / 1000000000)} B';
    } else if (amount >= 1000000) {
      return '${_millionFormat.format(amount / 1000000)} M';
    } else if (amount >= 1000) {
      return '${_millionFormat.format(amount / 1000)} K';
    } else {
      return _standardFormat.format(amount);
    }
  }

  static List<String> getFormatTypeNames() {
    return [
      'Standard (1,234.56)',
      'Indian (12.34 L)',
      'International (1.23 M)',
      'Compact (1.2K)',
    ];
  }

  static NumberFormatType getFormatTypeByIndex(int index) {
    switch (index) {
      case 0:
        return NumberFormatType.standard;
      case 1:
        return NumberFormatType.indian;
      case 2:
        return NumberFormatType.international;
      case 3:
        return NumberFormatType.compact;
      default:
        return NumberFormatType.indian;
    }
  }
}
