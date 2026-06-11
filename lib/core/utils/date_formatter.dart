import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;

/// Parses an ISO string and returns relative time, e.g., "Updated 10 minutes ago"
String formatRelativeTime(String isoString) {
  try {
    final dateTime = DateTime.parse(isoString);
    return 'Updated ${timeago.format(dateTime)}';
  } catch (e) {
    return 'Updated Unknown';
  }
}

/// Parses an ISO string and returns a strict format, e.g., "09 Jun 2026"
String formatStrictDate(String isoString) {
  try {
    final dateTime = DateTime.parse(isoString);
    return DateFormat('dd MMM yyyy').format(dateTime);
  } catch (e) {
    return 'Unknown Date';
  }
}

/// Parses an ISO string and returns deadline distance, e.g., "Closes Today", "Closes in 5 Days"
String formatDeadlineDistance(String isoString) {
  try {
    final dateTime = DateTime.parse(isoString);
    final now = DateTime.now();
    
    // Simple diff
    final difference = dateTime.difference(now);
    final days = difference.inDays;

    if (days < 0) {
      return "Closed";
    } else if (days == 0) {
      return "Closes Today";
    } else if (days == 1) {
      return "Closes Tomorrow";
    } else {
      return "Closes in $days Days";
    }
  } catch (e) {
    return 'Unknown Deadline';
  }
}
