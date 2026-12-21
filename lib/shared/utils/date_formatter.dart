const _months = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
];

const _weekdays = [
  'Monday',
  'Tuesday',
  'Wednesday',
  'Thursday',
  'Friday',
  'Saturday',
  'Sunday',
];

extension DateFormatter on DateTime {
  /// `Dec 1, 2026`
  String get shortDate => '${_months[month - 1]} $day, $year';

  /// `Tuesday, Dec 1, 2026`
  String get fullDate => '${_weekdays[weekday - 1]}, $shortDate';

  /// `Tuesday, Dec 1, 2026 | 9:05`
  String get fullDateTime =>
      '$fullDate | $hour:${minute.toString().padLeft(2, '0')}';
}
