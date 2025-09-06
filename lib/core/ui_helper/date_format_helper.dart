import 'package:easy_localization/easy_localization.dart';

String formatDate(String isoDate) {
  try {
    final dateTime = DateTime.parse(isoDate);
    return "${dateTime.year}/${dateTime.month.toString().padLeft(2, '0')}/${dateTime.day.toString().padLeft(2, '0')}";
  } catch (e) {
    return isoDate; // fallback in case parsing fails
  }
}


String formatApiDate(String dateString) {
  try {
    final date = DateTime.parse(dateString);
    return DateFormat('yyyy/MM/dd').format(date);
  } catch (e) {
    return dateString; // fallback if parsing fails
  }
}

String formatToHourMinute(String dateString) {
  try {
    final date = DateTime.parse(dateString);
    return DateFormat('HH:mm').format(date); // 24-hour format
  } catch (e) {
    return dateString; // fallback if parsing fails
  }
}

