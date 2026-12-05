/// Weekday and month names per language.
///
/// The wallpaper painter and generator have no `BuildContext`, so they cannot
/// reach the generated localizations. Keeping these small lists here lets them
/// localize dates by language code without depending on intl's locale data.
/// English is the fallback for any unsupported language.
library;

const _weekdaysShortEn = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
const _weekdaysShortTr = ['Pzt', 'Sal', 'Çar', 'Per', 'Cum', 'Cmt', 'Paz'];

const _monthsEn = [
  'January',
  'February',
  'March',
  'April',
  'May',
  'June',
  'July',
  'August',
  'September',
  'October',
  'November',
  'December',
];

const _monthsTr = [
  'Ocak',
  'Şubat',
  'Mart',
  'Nisan',
  'Mayıs',
  'Haziran',
  'Temmuz',
  'Ağustos',
  'Eylül',
  'Ekim',
  'Kasım',
  'Aralık',
];

/// Monday-first short weekday names, indexed by `weekday - 1`.
List<String> weekdaysShort(String languageCode) =>
    languageCode == 'tr' ? _weekdaysShortTr : _weekdaysShortEn;

/// Full month names, indexed by `month - 1`.
List<String> monthNames(String languageCode) =>
    languageCode == 'tr' ? _monthsTr : _monthsEn;

/// "November 2026" style header for the given month/year and language.
String monthYear(int month, int year, String languageCode) =>
    '${monthNames(languageCode)[month - 1]} $year';
