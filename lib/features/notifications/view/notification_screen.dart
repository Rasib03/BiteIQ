import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/app_colors.dart';
import '../../../app/app_dimensions.dart';
import '../../../app/app_text_styles.dart';
import '../../../data/models/notification_item.dart';
import '../viewmodel/notification_viewmodel.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Get.find<NotificationViewModel>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark
          ? AppColors.darkBackground
          : AppColors.lightBackground,
      appBar: _NotificationAppBar(vm: vm, isDark: isDark),
      body: Obx(() {
        if (vm.items.isEmpty) return _EmptyState(isDark: isDark);
        return ListView.separated(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.screenPadding,
            vertical: AppDimensions.paddingXL,
          ),
          itemCount: vm.items.length,
          separatorBuilder: (_, __) =>
              const SizedBox(height: AppDimensions.spaceMD),
          itemBuilder: (_, i) {
            final item = vm.items[i];
            return _NotificationTile(
              item: item,
              isDark: isDark,
              onTap: () => vm.markRead(item.id),
              onDismiss: () => vm.remove(item.id),
            );
          },
        );
      }),
    );
  }
}

class _NotificationAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const _NotificationAppBar({required this.vm, required this.isDark});
  final NotificationViewModel vm;
  final bool isDark;

  @override
  Size get preferredSize => const Size.fromHeight(AppDimensions.appBarHeight);

  @override
  Widget build(BuildContext context) {
    final textColor = isDark
        ? AppColors.textPrimaryDark
        : AppColors.textPrimaryLight;

    return AppBar(
      title: Text(
        'Notifications',
        style: AppTextStyles.headlineSmall(color: textColor),
      ),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_rounded),
        onPressed: () => Get.back(),
      ),
      actions: [
        Obx(() {
          if (!vm.hasUnread) return const SizedBox.shrink();
          return TextButton(
            onPressed: vm.markAllRead,
            child: Text(
              'Mark all read',
              style: AppTextStyles.labelMedium(color: AppColors.primary),
            ),
          );
        }),
      ],
    );
  }
}

class _NotificationTile extends StatelessWidget {
  const _NotificationTile({
    required this.item,
    required this.isDark,
    required this.onTap,
    required this.onDismiss,
  });

  final NotificationItem item;
  final bool isDark;
  final VoidCallback onTap;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final cfg = _typeConfig(item.type);
    final textPrimary = isDark
        ? AppColors.textPrimaryDark
        : AppColors.textPrimaryLight;
    final textSecondary = isDark
        ? AppColors.textSecondaryDark
        : AppColors.textSecondaryLight;

    return Dismissible(
      key: ValueKey(item.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onDismiss(),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: AppDimensions.spaceXL),
        decoration: BoxDecoration(
          color: AppColors.error.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(AppDimensions.radiusLG),
        ),
        child: const Icon(Icons.delete_outline_rounded, color: AppColors.error),
      ),
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(AppDimensions.paddingDefault),
          decoration: BoxDecoration(
            color: item.isRead
                ? (isDark ? AppColors.darkCard : AppColors.lightSurface)
                : (isDark
                      ? AppColors.primary.withValues(alpha: 0.10)
                      : AppColors.primaryLight),
            borderRadius: BorderRadius.circular(AppDimensions.radiusLG),
            border: item.isRead
                ? null
                : Border.all(
                    color: AppColors.primary.withValues(alpha: 0.30),
                    width: 1,
                  ),
            boxShadow: isDark
                ? null
                : [
                    BoxShadow(
                      color: AppColors.black.withValues(alpha: 0.04),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: cfg.bgColor,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusMD),
                ),
                child: Center(
                  child: Text(cfg.emoji, style: const TextStyle(fontSize: 20)),
                ),
              ),

              const SizedBox(width: AppDimensions.spaceMD),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            item.title,
                            style: AppTextStyles.labelLarge(color: textPrimary)
                                .copyWith(
                                  fontWeight: item.isRead
                                      ? FontWeight.w500
                                      : FontWeight.w700,
                                ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (!item.isRead)
                          Container(
                            width: 8,
                            height: 8,
                            margin: const EdgeInsets.only(
                              left: AppDimensions.spaceSM,
                            ),
                            decoration: const BoxDecoration(
                              color: AppColors.primary,
                              shape: BoxShape.circle,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: AppDimensions.spaceXXS),
                    Text(
                      item.body,
                      style: AppTextStyles.bodySmall(color: textSecondary),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: AppDimensions.spaceSM),
                    Text(
                      _timeAgo(item.createdAt),
                      style: AppTextStyles.caption(
                        color: isDark
                            ? AppColors.textDisabledDark
                            : AppColors.grey400,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static String _timeAgo(DateTime dt) {
    final diff = DateTime.now().difference(dt);
    if (diff.inSeconds < 60) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays == 1) return 'Yesterday';
    return '${diff.inDays}d ago';
  }
}

class _TypeConfig {
  const _TypeConfig({required this.emoji, required this.bgColor});
  final String emoji;
  final Color bgColor;
}

_TypeConfig _typeConfig(NotificationType t) {
  switch (t) {
    case NotificationType.meal:
      return const _TypeConfig(emoji: '🍽️', bgColor: AppColors.secondaryLight);
    case NotificationType.water:
      return const _TypeConfig(emoji: '💧', bgColor: AppColors.infoLight);
    case NotificationType.goal:
      return const _TypeConfig(emoji: '🎯', bgColor: AppColors.successLight);
    case NotificationType.summary:
      return const _TypeConfig(emoji: '📊', bgColor: AppColors.primaryLight);
    case NotificationType.system:
      return const _TypeConfig(emoji: '🔔', bgColor: AppColors.warningLight);
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.isDark});
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.spaceXXXL),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkCard : AppColors.primaryLight,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.notifications_none_rounded,
                size: 44,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: AppDimensions.spaceXL),
            Text(
              'All caught up!',
              style: AppTextStyles.headlineSmall(
                color: isDark
                    ? AppColors.textPrimaryDark
                    : AppColors.textPrimaryLight,
              ),
            ),
            const SizedBox(height: AppDimensions.spaceSM),
            Text(
              'You have no notifications right now.\nCheck back later.',
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyMedium(
                color: isDark
                    ? AppColors.textSecondaryDark
                    : AppColors.textSecondaryLight,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
