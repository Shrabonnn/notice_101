import 'package:easy_localization/easy_localization.dart';

// "14:05:00" -> "2:05 PM" (or "২:০৫ পিএম" in Bangla).
String formatTime(String hhmmss, String languageCode) {
  final parts = hhmmss.split(':');
  final hour = int.parse(parts[0]);
  final hour12 = hour % 12 == 0 ? 12 : hour % 12;
  final text =
      '$hour12:${parts[1]} ${(hour < 12 ? 'time.am' : 'time.pm').tr()}';
  return languageCode == 'bn' ? _toBanglaDigits(text) : text;
}

String _toBanglaDigits(String text) {
  const bangla = ['০', '১', '২', '৩', '৪', '৫', '৬', '৭', '৮', '৯'];
  return text.replaceAllMapped(RegExp(r'\d'), (m) => bangla[int.parse(m[0]!)]);
}
