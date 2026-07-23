import 'package:get/get.dart';
import 'package:uuid/uuid.dart';

import '../../../data/models/notification_item.dart';

class NotificationViewModel extends GetxController {
  static const _uuid = Uuid();

  final _items = RxList<NotificationItem>([]);

  List<NotificationItem> get items => _items;
  int get unreadCount => _items.where((n) => !n.isRead).length;
  bool get hasUnread => unreadCount > 0;

  @override
  void onInit() {
    super.onInit();
    _seedDefaults();
  }

  void add({
    required String title,
    required String body,
    required NotificationType type,
  }) {
    _items.insert(
      0,
      NotificationItem(
        id: _uuid.v4(),
        title: title,
        body: body,
        type: type,
        createdAt: DateTime.now(),
      ),
    );
  }

  void markRead(String id) {
    final idx = _items.indexWhere((n) => n.id == id);
    if (idx == -1) return;
    _items[idx] = _items[idx].copyWith(isRead: true);
    _items.refresh();
  }

  void markAllRead() {
    for (int i = 0; i < _items.length; i++) {
      if (!_items[i].isRead) {
        _items[i] = _items[i].copyWith(isRead: true);
      }
    }
    _items.refresh();
  }

  void remove(String id) => _items.removeWhere((n) => n.id == id);

  void clearAll() => _items.clear();

  void _seedDefaults() {
    final now = DateTime.now();
    _items.addAll([
      NotificationItem(
        id: _uuid.v4(),
        title: '🍳 Time for Breakfast!',
        body: 'Start your day right — log your breakfast in BiteIQ.',
        type: NotificationType.meal,
        createdAt: now.subtract(const Duration(minutes: 10)),
        isRead: false,
      ),
      NotificationItem(
        id: _uuid.v4(),
        title: '💧 Hydration Check',
        body: 'Have you had enough water today? Tap to log your intake.',
        type: NotificationType.water,
        createdAt: now.subtract(const Duration(hours: 1)),
        isRead: false,
      ),
      NotificationItem(
        id: _uuid.v4(),
        title: '📊 Yesterday\'s Summary',
        body: 'You hit 87 % of your calorie goal yesterday. Great effort!',
        type: NotificationType.summary,
        createdAt: now.subtract(const Duration(hours: 14)),
        isRead: true,
      ),
    ]);
  }
}
