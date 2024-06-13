import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme.dart';

class SelectDateRange {
  SelectDateRange._();

  static Future<DateTimeRange?> show({
    required BuildContext context,
    DateTime? selected,
    DateTime? firstDate,
    required String title,
    String? subTitle,
  }) async {
    DateTimeRange? datesTime;
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.65,
      ),
      builder: (BuildContext context) {
        return ChooseDateRangeWidget(
          title: title,
          subTitle: subTitle,
          firstDate: firstDate,
          selected: selected,
          onSelect: (DateTimeRange? value) {
            datesTime = value;
          },
        );
      },
    );
    return datesTime;
  }
}

class ChooseDateRangeWidget extends StatefulWidget {
  final DateTime? selected;
  final DateTime? firstDate;
  final String title;
  final String? subTitle;
  final ValueChanged<DateTimeRange?> onSelect;
  const ChooseDateRangeWidget({
    super.key,
    this.selected,
    this.firstDate,
    required this.title,
    this.subTitle,
    required this.onSelect,
  });

  @override
  ChooseDateRangeWidgetState createState() => ChooseDateRangeWidgetState();
}

class ChooseDateRangeWidgetState extends State<ChooseDateRangeWidget> {
  void _onSelect(DateTimeRange locale) {
    widget.onSelect(locale);
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations localisation = AppLocalizations.of(context)!;

    return DecoratedBox(
      decoration: ShapeDecoration(
        color: Theme.of(context).colorScheme.background,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(
            height: 30.0,
          ),

          /// Title and button action
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.title,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(
                  height: 12,
                ),
                if (widget.subTitle != null) ...[
                  Text(
                    widget.subTitle!,
                    style: Theme.of(context).textTheme.displayMedium,
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(
            height: 15,
          ),

          Expanded(
            child: SingleChildScrollView(
              physics: const ScrollPhysics(),
              child: Column(
                children: [
                  CalendarDatePicker2(
                    config: CalendarDatePicker2Config(
                      // date avant laquelle on peut plus choisir
                      firstDate: widget
                          .firstDate, 
                       // date selectionné par defaut
                      currentDate: widget.selected ??
                          DateTime.now(),
                      calendarType: CalendarDatePicker2Type.range,
                      todayTextStyle:
                          Theme.of(context).textTheme.titleSmall?.copyWith(
                                fontSize: 17,
                                color: Theme.of(context).primaryColor,
                              ),
                      dayTextStyle:
                          Theme.of(context).textTheme.titleSmall?.copyWith(
                                fontSize: 17,
                              ),
                      selectedDayTextStyle:
                          Theme.of(context).textTheme.titleSmall?.copyWith(
                                fontSize: 17,
                                color: Themer.whiteColor,
                              ),
                      disabledDayTextStyle:
                          Theme.of(context).textTheme.bodyLarge,
                      weekdayLabelTextStyle: Theme.of(context)
                          .textTheme
                          .bodyMedium
                          ?.copyWith(fontWeight: FontWeight.w600),
                      lastMonthIcon: Icon(
                        Icons.arrow_back_ios,
                        color: Theme.of(context).primaryColor,
                      ),
                      nextMonthIcon: Icon(
                        Icons.arrow_forward_ios,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                    value: const [],
                    onValueChanged: (List<DateTime?> dates) {
                      if (dates.length == 2) {
                        DateTime? start = dates[0];
                        DateTime? end = dates[1];
                        if (start != null && end != null) {
                          _onSelect(DateTimeRange(
                            start: start,
                            end: end,
                          ));
                        }
                      }
                    },
                  ),
                ],
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20.0,
              vertical: 10,
            ),
            child: ElevatedButton(
              onPressed: () => context.pop(),
              child: Text(localisation.popupSelectDateBtnValider),
            ),
          ),
        ],
      ),
    );
  }
}
