import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app/app_colors.dart';
import '../../../../app/app_dimensions.dart';
import '../../../../app/app_text_styles.dart';
import '../../../../app/route_names.dart';
import '../../../notifications/viewmodel/notification_viewmodel.dart';
import '../../viewmodel/home_viewmodel.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(AppDimensions.appBarHeight);

  @override
  Widget build(BuildContext context) {
    final vm = Get.find<HomeViewModel>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Obx(
      () => AppBar(
        automaticallyImplyLeading: false,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '${vm.greeting}, ${vm.userName} 👋',
              style: AppTextStyles.headlineSmall(
                color: isDark
                    ? AppColors.textPrimaryDark
                    : AppColors.textPrimaryLight,
              ),
            ),
            Text(
              "home_daily_overview".tr,
              style: AppTextStyles.caption(
                color: isDark
                    ? AppColors.textSecondaryDark
                    : AppColors.textSecondaryLight,
              ),
            ),
          ],
        ),
        centerTitle: false,
        actions: [
          Obx(() {
            final notifVm = Get.find<NotificationViewModel>();
            final hasUnread = notifVm.hasUnread;
            return Stack(
              children: [
                IconButton(
                  icon: Icon(
                    hasUnread
                        ? Icons.notifications_rounded
                        : Icons.notifications_outlined,
                    color: isDark
                        ? AppColors.textPrimaryDark
                        : AppColors.grey700,
                  ),
                  onPressed: () => Get.toNamed(Routes.notifications),
                ),
                if (hasUnread)
                  Positioned(
                    top: 10,
                    right: 10,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: AppColors.error,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
              ],
            );
          }),
          GestureDetector(
            onTap: () => Get.toNamed(Routes.profile),
            child: Padding(
              padding: const EdgeInsets.only(
                right: AppDimensions.paddingDefault,
              ),
              child: CircleAvatar(
                radius: 18,
                backgroundColor: AppColors.primary,
                child: Text(
                  vm.avatarInitials,
                  style: AppTextStyles.labelMedium(color: AppColors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
