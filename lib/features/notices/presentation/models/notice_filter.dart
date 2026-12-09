/// The chips at the top. Only one can be selected at a time.
/// `labelKey` is a translation key, so the label is never hard-coded.
enum NoticeFilter {
  all('filter.all'),
  unread('filter.unread'),
  exams('filter.exams'),
  classes('filter.classes'),
  general('filter.general');

  const NoticeFilter(this.labelKey);

  final String labelKey;
}
