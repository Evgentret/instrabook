// core/utils/time_utils.dart

String getWeekdayName(int weekday) {
  const weekdays = ['Вс', 'Пн', 'Вт', 'Ср', 'Чт', 'Пт', 'Сб'];
  return weekdays[weekday % 7];
}

bool isSameDay(DateTime date1, DateTime date2) {
  return date1.year == date2.year &&
      date1.month == date2.month &&
      date1.day == date2.day;
}

DateTime roundToNext15Minutes(DateTime dateTime) {
  int minute = dateTime.minute;
  int remainder = minute % 15;
  if (remainder == 0) return dateTime;

  return dateTime.add(Duration(minutes: 15 - remainder));
}

String formatDuration(Duration duration) {
  final hours = duration.inHours;
  final minutes = duration.inMinutes % 60;

  if (hours == 0) {
    return '$minutes мин';
  } else if (minutes == 0) {
    return '$hours ч';
  } else {
    return '$hours ч $minutes мин';
  }
}

// Добавляем более подробное форматирование
String formatDurationDetailed(Duration duration) {
  final hours = duration.inHours;
  final minutes = duration.inMinutes % 60;

  if (hours == 0) {
    return '$minutes ${_getMinutesText(minutes)}';
  } else if (minutes == 0) {
    return '$hours ${_getHoursText(hours)}';
  } else {
    return '$hours ${_getHoursText(hours)} $minutes ${_getMinutesText(minutes)}';
  }
}

String _getHoursText(int hours) {
  if (hours == 1) return 'час';
  if (hours >= 2 && hours <= 4) return 'часа';
  return 'часов';
}

String _getMinutesText(int minutes) {
  if (minutes == 1) return 'минута';
  if (minutes >= 2 && minutes <= 4) return 'минуты';
  return 'минут';
}