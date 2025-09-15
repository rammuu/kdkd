import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kdkd_mobile/common/appbar/custom_app_bar.dart';
import 'package:kdkd_mobile/common/button/custom_button_half_round.dart';
import 'package:kdkd_mobile/common/progess/custom_progress_bar.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';
import 'package:kdkd_mobile/core/theme/fonts.dart';
import 'package:table_calendar/table_calendar.dart';

class ChildLoanStep02 extends StatefulWidget {
  const ChildLoanStep02({super.key});

  @override
  State<ChildLoanStep02> createState() => _ChildLoanStep02State();
}

class _ChildLoanStep02State extends State<ChildLoanStep02> {
  DateTime? _startday;
  DateTime? _endday;
  DateTime _focusedDay = DateTime.now();

  @override
  Widget build(BuildContext context) {
    String rangeText = "상환 기간을 선택해주세요";
    if (_startday != null && _endday != null) {
      rangeText =
          '${_startday!.month}월 ${_startday!.day}일 ~ ${_endday!.month}월 ${_endday!.day}일';
    } else if (_startday != null) {
      rangeText = '${_startday!.month}월 ${_startday!.day}일';
    }

    return Scaffold(
      appBar: const CustomAppBar(
        title: "빌리기",
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 36.0),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                children: [
                  const SizedBox(
                    height: 20,
                  ),
                  const CustomProgressBar(
                    value: 0.25,
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Text(
                    "STEP 02",
                    style:
                        AppFonts.labelLarge.copyWith(color: AppColors.primary),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Text(
                    "상환일 설정하기",
                    style: AppFonts.labelLarge,
                  ),
                  Text(
                    "상환일이란?\n빌린 돈을 돌려주는 날의 약속",
                    style: AppFonts.bodySmall,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(
                    height: 78,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        rangeText,
                        style: AppFonts.headlineMedium,
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  TableCalendar(
                    locale: 'ko_KR',
                    firstDay: DateTime.now(),
                    lastDay: DateTime.utc(2030, 3, 14),
                    focusedDay: _focusedDay,
                    rangeStartDay: _startday,
                    rangeEndDay: _endday,
                    rangeSelectionMode: RangeSelectionMode.toggledOn,
                    onRangeSelected: (start, end, focusedDay) {
                      setState(() {
                        _startday = start;
                        _endday = end;
                        _focusedDay = focusedDay;
                      });
                    },
                    headerStyle: HeaderStyle(
                      titleCentered: true,
                      titleTextFormatter: (date, locale) =>
                          DateFormat.yMMMMd(locale).format(date),
                      formatButtonVisible: false,
                      titleTextStyle: const TextStyle(
                        fontSize: 20.0,
                        color: AppColors.primary,
                      ),
                      headerPadding: const EdgeInsets.symmetric(vertical: 4.0),
                      leftChevronIcon: const Icon(
                        Icons.arrow_left,
                        size: 40.0,
                      ),
                      rightChevronIcon: const Icon(
                        Icons.arrow_right,
                        size: 40.0,
                      ),
                    ),
                    calendarStyle: const CalendarStyle(
                      selectedTextStyle: TextStyle(
                        color: AppColors.lavenderPale,
                        fontSize: 16.0,
                      ),
                      selectedDecoration: BoxDecoration(
                        color: AppColors.violet,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CustomButtonHalfRound(
        text: "등록",
        onPressed: () {},
      ),
    );
  }
}
