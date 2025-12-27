import 'package:intl/intl.dart';

/// Format DateTime into "MMM d, yyyy"
String formattedDateFromDateTime(DateTime dateTime) {
  return DateFormat('MMM d, yyyy').format(dateTime);
}
