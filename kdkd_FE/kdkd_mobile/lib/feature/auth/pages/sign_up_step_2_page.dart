import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:kdkd_mobile/common/appbar/custom_app_bar.dart';
import 'package:kdkd_mobile/common/progress/custom_progress_bar.dart';
import 'package:kdkd_mobile/common/text_field/custom_text_field_with_label.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';
import 'package:kdkd_mobile/core/theme/fonts.dart';
import 'package:kdkd_mobile/feature/auth/models/sign_up_model.dart';
import 'package:kdkd_mobile/feature/auth/providers/sign_up_provider.dart';
import 'package:table_calendar/table_calendar.dart';

class SignUpStep2Page extends ConsumerStatefulWidget {
  const SignUpStep2Page({super.key});

  @override
  ConsumerState<SignUpStep2Page> createState() => _SignUpStep2PageState();
}

class _SignUpStep2PageState extends ConsumerState<SignUpStep2Page> {
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  DateTime? _birthDate;
  DateTime _selectedDate = DateTime.now();
  bool _showCalendar = false;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _onDateSelected(DateTime selectedDay, DateTime focusedDay) {
    setState(() {
      _birthDate = selectedDay;
      _selectedDate = selectedDay;
      _showCalendar = false;
    });
    final birthDateString =
        "${selectedDay.year}-${selectedDay.month.toString().padLeft(2, '0')}-${selectedDay.day.toString().padLeft(2, '0')}";
    ref.read(signUpProvider.notifier).setBirthDate(birthDateString);
  }

  @override
  Widget build(BuildContext context) {
    final signUpState = ref.watch(signUpProvider);
    final assetPath =
        signUpState.userRole == UserRole.parent ? 'assets/svgs/parent_avatar.svg' : 'assets/svgs/child_avatar.svg';

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus(); // 키보드 내리기
      },
      child: SafeArea(
        top: false,
        child: Scaffold(
          appBar: CustomAppBar(
            title: '회원가입',
            useBackspace: true,
            actionType: AppBarActionType.none,
          ),
          body: Padding(
            padding: const EdgeInsets.all(36),
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomProgressBar(value: 1),
                        const SizedBox(height: 24),
                        Center(
                          child: SvgPicture.asset(assetPath, width: 80, height: 80),
                        ),
                        const SizedBox(height: 24),
                        CustomTextFieldWithLabel(
                          title: "이름",
                          keyboardType: TextInputType.text,
                          onChanged: (val) {
                            _nameController.text = val;
                            ref.read(signUpProvider.notifier).setName(val);
                          },
                        ),
                        const SizedBox(height: 16),
                        CustomTextFieldWithLabel(
                          title: "전화번호",
                          keyboardType: TextInputType.phone,
                          controller: _phoneController,
                          autoFormat: true,
                          onChanged: (val) {
                            ref.read(signUpProvider.notifier).setPhone(val);
                          },
                        ),
                        const SizedBox(height: 16),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  '생년월일',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.darkGray,
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () => setState(() => _showCalendar = !_showCalendar),
                                  child: Container(
                                    padding: EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: AppColors.grayBorder,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      DateFormat('yyyy년 MM월 dd일').format(_selectedDate),
                                      style: AppFonts.titleSmall.copyWith(
                                        color: AppColors.blueAccent,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            if (_showCalendar) ...[
                              const SizedBox(height: 16),
                              Container(
                                decoration: BoxDecoration(
                                  border: Border.all(color: AppColors.grayBorder),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: TableCalendar(
                                  locale: 'ko_KR',
                                  firstDay: DateTime(1900),
                                  lastDay: DateTime.now(),
                                  focusedDay: _selectedDate,
                                  selectedDayPredicate: (day) => isSameDay(_birthDate, day),
                                  onDaySelected: _onDateSelected,
                                  headerStyle: HeaderStyle(
                                    titleCentered: true,
                                    titleTextFormatter: (date, locale) => DateFormat.yMMMM(locale).format(date),
                                    formatButtonVisible: false,
                                    titleTextStyle: const TextStyle(
                                      fontSize: 18.0,
                                      color: AppColors.black,
                                    ),
                                    headerPadding: const EdgeInsets.symmetric(vertical: 8.0),
                                    leftChevronIcon: const Icon(Icons.arrow_left, size: 30.0),
                                    rightChevronIcon: const Icon(Icons.arrow_right, size: 30.0),
                                  ),
                                  calendarStyle: const CalendarStyle(
                                    todayDecoration: BoxDecoration(),
                                    todayTextStyle: TextStyle(color: AppColors.black, fontSize: 14.0),
                                    selectedTextStyle: TextStyle(color: AppColors.white, fontSize: 14.0),
                                    selectedDecoration: BoxDecoration(
                                      color: AppColors.violet,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                // 👇 하단 고정 버튼
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: ref.read(signUpProvider.notifier).canComplete
                        ? () {
                            ref.read(signUpProvider.notifier).completeSignUp(context);
                          }
                        : () {
                            print(ref.watch(signUpProvider).toString());
                          },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.violet,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      "회원가입 완료",
                      style: AppFonts.titleMedium.copyWith(color: AppColors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
