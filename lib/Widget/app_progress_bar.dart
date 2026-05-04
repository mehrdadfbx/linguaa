import 'package:flutter/material.dart';
import 'package:lingua/constants/app_colors.dart';

class AppProgressBar extends StatelessWidget {
  final double progress;
  final VoidCallback? onClose; // برای مدیریت دکمه بستن

  const AppProgressBar({super.key, required this.progress, this.onClose});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 0),
      child: Container(
        padding: const EdgeInsets.only(left: 16, right: 16),
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height * 0.07,
        color: AppColors.neutral0, // مطمئن شو AppColors تعریف شده باشد
        child: Row(
          children: [
            // دکمه بستن
            GestureDetector(
              onTap: onClose ?? () => Navigator.pop(context),
              child: Container(
                width: 30,
                height: 30,
                decoration: const BoxDecoration(
                  color: AppColors.neutral200,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.close,
                  color: AppColors.neutral400,
                  size: 20,
                  weight: 700,
                ),
              ),
            ),
            const SizedBox(width: 16),
            // نوار پیشرفت با طراحی تزئینی
            Expanded(
              child: Stack(
                children: [
                  Positioned(
                    top: MediaQuery.of(context).size.height * 0.028,
                    left: MediaQuery.of(context).size.width * 0.003,
                    right: MediaQuery.of(context).size.width * 0.05,
                    child: SizedBox(
                      height: 16,
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          final fillWidth = constraints.maxWidth * progress;
                          return Stack(
                            children: [
                              // پس‌زمینه نوار
                              Container(
                                width: constraints.maxWidth,
                                height: double.infinity,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFBE4D5),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                              // نوار پیشرفت اصلی
                              Container(
                                width: fillWidth,
                                height: double.infinity,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  gradient: const LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      AppColors.warning500,
                                      AppColors.secondary500,
                                    ],
                                  ),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(20),
                                  child: Stack(
                                    children: [
                                      // خط سفید بالایی
                                      Positioned(
                                        top: 3,
                                        left: 16,
                                        right: 9,
                                        height: 3,
                                        child: Container(
                                          decoration: BoxDecoration(
                                            color: Colors.white.withOpacity(
                                              0.3,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                          ),
                                        ),
                                      ),
                                      // شکل نارنجی کج
                                      Positioned(
                                        top: 4,
                                        left: 2,
                                        child: Transform.rotate(
                                          angle: -0.5,
                                          child: Container(
                                            width: 7,
                                            height: 4,
                                            decoration: BoxDecoration(
                                              color: const Color(0xFFFFCCAA),
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                          ),
                                        ),
                                      ),
                                      // نقطه نارنجی
                                      Positioned(
                                        top: 10,
                                        left: 3.5,
                                        child: Container(
                                          width: 3,
                                          height: 3,
                                          decoration: const BoxDecoration(
                                            color: Color(0xFFFFCCAA),
                                            shape: BoxShape.circle,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
