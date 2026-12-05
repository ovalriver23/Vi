import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';
import 'package:vi/app/palette.dart';
import 'package:vi/core/local_date.dart';
import 'package:vi/core/minutes.dart';
import 'package:vi/features/tasks/domain/task.dart';
import 'package:vi/features/wallpaper/domain/wallpaper_layout.dart';

/// Draws the lock-screen plan on top of the user's background.
///
/// This is the single source of truth for what the lock screen looks like: the
/// in-app preview and the exported PNG both paint through it. The canvas size
/// is the output in physical pixels; font and line sizes are multiplied by
/// [pixelRatio] so the result looks the same on every density.
class WallpaperPainter extends CustomPainter {
  new({
    required this.background,
    required this.tasks,
    required this.highlightedDay,
    required this.today,
    required this.daysShown,
    required this.weekStart,
    required this.cardOpacity,
    required this.textBrightness,
    required this.platform,
    required this.pixelRatio,
    required this.weekdayLabels,
  });

  final ui.Image? background;
  final List<Task> tasks;
  final LocalDate highlightedDay;
  final LocalDate today;
  final int daysShown;
  final int weekStart;
  final double cardOpacity;
  final Brightness textBrightness;
  final WallpaperPlatform platform;
  final double pixelRatio;

  /// Monday-first short weekday names, localized by the caller (the painter has
  /// no `BuildContext`).
  final List<String> weekdayLabels;

  Color get _textColor => textBrightness == Brightness.dark
      ? const Color(0xDD1A1A1A)
      : Colors.white;

  @override
  void paint(Canvas canvas, Size size) {
    _paintBackground(canvas, size);

    final top = size.height * WallpaperLayout.topSafeFraction(platform);
    final bottom = size.height * (1 - WallpaperLayout.bottomSafeFraction);
    final sidePad = size.width * WallpaperLayout.gridSidePaddingFraction;
    final gap = size.width * WallpaperLayout.columnGapFraction;

    final days = visibleDaysForWeekOf(
      highlightedDay,
      daysShown: daysShown,
      weekStart: weekStart,
    );
    final byDay = _groupByDay();
    final columnWidth =
        (size.width - sidePad * 2 - gap * (days.length - 1)) / days.length;

    for (var i = 0; i < days.length; i++) {
      final left = sidePad + i * (columnWidth + gap);
      final rect = Rect.fromLTWH(left, top, columnWidth, bottom - top);
      _paintColumn(canvas, rect, days[i], byDay[days[i]] ?? const []);
    }
  }

  void _paintBackground(Canvas canvas, Size size) {
    final image = background;
    if (image == null) {
      canvas.drawRect(
        Offset.zero & size,
        Paint()..color = const Color(0xFF2A2A2E),
      );
      return;
    }
    paintImage(
      canvas: canvas,
      rect: Offset.zero & size,
      image: image,
      fit: BoxFit.cover,
      filterQuality: FilterQuality.high,
    );
  }

  Map<LocalDate, List<Task>> _groupByDay() {
    final map = <LocalDate, List<Task>>{};
    for (final task in tasks) {
      (map[task.day] ??= []).add(task);
    }
    return map;
  }

  void _paintColumn(
    Canvas canvas,
    Rect rect,
    LocalDate day,
    List<Task> dayTasks,
  ) {
    final isPast = day.isBefore(today);
    if (isPast) {
      canvas.saveLayer(
        rect,
        Paint()
          ..color = const Color.fromRGBO(
            0,
            0,
            0,
            WallpaperLayout.pastDayOpacity,
          ),
      );
    }

    final headerHeight = _paintHeader(canvas, rect, day);
    final cardsTop = rect.top + headerHeight + 6 * pixelRatio;
    _paintCards(
      canvas,
      Rect.fromLTRB(rect.left, cardsTop, rect.right, rect.bottom),
      dayTasks,
    );

    if (isPast) canvas.restore();
  }

  /// Draws the weekday name and date number, highlighting today, and returns
  /// the height it used.
  double _paintHeader(Canvas canvas, Rect rect, LocalDate day) {
    final isHighlighted = day == highlightedDay;
    final weekday = _text(
      weekdayLabels[day.weekday - 1].toUpperCase(),
      fontSize: 10 * pixelRatio,
      color: _textColor,
      weight: FontWeight.w600,
    );
    final number = _text(
      '${day.day}',
      fontSize: 16 * pixelRatio,
      color: isHighlighted ? Colors.white : _textColor,
      weight: FontWeight.bold,
    );

    final centerX = rect.left + rect.width / 2;
    weekday.paint(canvas, Offset(centerX - weekday.width / 2, rect.top));

    final numberTop = rect.top + weekday.height + 3 * pixelRatio;
    if (isHighlighted) {
      final diameter = number.height + 8 * pixelRatio;
      canvas.drawCircle(
        Offset(centerX, numberTop + number.height / 2),
        diameter / 2,
        Paint()..color = AppPalette.blue,
      );
    }
    number.paint(canvas, Offset(centerX - number.width / 2, numberTop));

    return weekday.height + 3 * pixelRatio + number.height + 8 * pixelRatio;
  }

  void _paintCards(Canvas canvas, Rect area, List<Task> dayTasks) {
    if (dayTasks.isEmpty) return;

    final column = splitDayColumn(dayTasks);
    final rowGap = 4 * pixelRatio;
    const rows = WallpaperLayout.maxCardsPerDay;
    final rowHeight = (area.height - rowGap * (rows - 1)) / rows;

    for (var i = 0; i < column.cards.length; i++) {
      final cardTop = area.top + i * (rowHeight + rowGap);
      _paintCard(
        canvas,
        Rect.fromLTWH(area.left, cardTop, area.width, rowHeight),
        column.cards[i],
      );
    }

    if (column.hasOverflow) {
      final labelTop = area.top + column.cards.length * (rowHeight + rowGap);
      _text(
        '+${column.hiddenCount}',
        fontSize: 11 * pixelRatio,
        color: _textColor,
        weight: FontWeight.w600,
      ).paint(canvas, Offset(area.left + 4 * pixelRatio, labelTop));
    }
  }

  void _paintCard(Canvas canvas, Rect rect, Task task) {
    final radius = Radius.circular(8 * pixelRatio);
    final color = AppPalette.byIndex(task.colorIndex);
    final opacity = task.isDone ? cardOpacity * 0.6 : cardOpacity;
    canvas.drawRRect(
      RRect.fromRectAndRadius(rect, radius),
      Paint()..color = color.withValues(alpha: opacity),
    );

    final pad = 5 * pixelRatio;
    final maxWidth = rect.width - pad * 2;
    var y = rect.top + pad;

    final start = task.startMinute;
    if (start != null) {
      final end = task.endMinute;
      final timeText = end == null
          ? Minutes.format(start)
          : '${Minutes.format(start)}–${Minutes.format(end)}';
      final time = _text(
        timeText,
        fontSize: 9 * pixelRatio,
        color: _textColor,
        weight: FontWeight.w500,
        maxWidth: maxWidth,
      )..paint(canvas, Offset(rect.left + pad, y));
      y += time.height + 1 * pixelRatio;
    }

    _text(
      task.title,
      fontSize: 11 * pixelRatio,
      color: _textColor,
      maxWidth: maxWidth,
      maxLines: start == null ? 2 : 1,
      strike: task.isDone,
    ).paint(canvas, Offset(rect.left + pad, y));
  }

  TextPainter _text(
    String value, {
    required double fontSize,
    required Color color,
    FontWeight? weight,
    int maxLines = 1,
    bool strike = false,
    double maxWidth = double.infinity,
  }) {
    return TextPainter(
      text: TextSpan(
        text: value,
        style: TextStyle(
          fontSize: fontSize,
          color: color,
          fontWeight: weight,
          decoration: strike ? TextDecoration.lineThrough : null,
          decorationColor: color,
        ),
      ),
      maxLines: maxLines,
      ellipsis: '…',
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: maxWidth);
  }

  @override
  bool shouldRepaint(WallpaperPainter old) =>
      old.background != background ||
      old.tasks != tasks ||
      old.highlightedDay != highlightedDay ||
      old.today != today ||
      old.daysShown != daysShown ||
      old.weekStart != weekStart ||
      old.cardOpacity != cardOpacity ||
      old.textBrightness != textBrightness ||
      old.platform != platform ||
      old.pixelRatio != pixelRatio ||
      old.weekdayLabels != weekdayLabels;
}
