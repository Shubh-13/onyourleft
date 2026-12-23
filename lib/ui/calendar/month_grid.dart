import 'package:material_ui/material_ui.dart';

class MonthGrid extends StatelessWidget {
  const MonthGrid({
    super.key,
    required this.month,
    required this.selectedDay,
    required this.markedDays,
    required this.onSelectDay,
  });

  final DateTime month;
  final int selectedDay;
  final Set<int> markedDays;
  final ValueChanged<int> onSelectDay;

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).colorScheme.primary;
    final daysInMonth = DateTime(month.year, month.month + 1, 0).day;
    final firstWeekday = DateTime(month.year, month.month, 1).weekday;
    final leading = firstWeekday - 1;

    return GridView.count(
      crossAxisCount: 7,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        for (var i = 0; i < leading; i++) const SizedBox.shrink(),
        for (var day = 1; day <= daysInMonth; day++)
          GestureDetector(
            onTap: () => onSelectDay(day),
            child: Center(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 160),
                width: 36,
                height: 36,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: day == selectedDay ? accent : Colors.transparent,
                  shape: BoxShape.circle,
                  border: markedDays.contains(day) && day != selectedDay
                      ? Border.all(color: accent.withValues(alpha: 0.7))
                      : null,
                ),
                child: Text(
                  '$day',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: day == selectedDay
                        ? const Color(0xFF0B0B0D)
                        : Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
