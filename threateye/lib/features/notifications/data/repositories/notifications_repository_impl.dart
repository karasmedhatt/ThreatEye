import '../../domain/entities/notification_entity.dart';
import '../../domain/repositories/notifications_repository.dart';
<<<<<<< HEAD
import '../datasources/notification_remote_data_source.dart';

/// Concrete [NotificationsRepository].
///
/// Sprint 3 — mock data purged. Delegates to [NotificationRemoteDataSource]
/// which calls `GET /v1/mobile/notifications` on the SecureNet backend.
class NotificationsRepositoryImpl implements NotificationsRepository {
  final NotificationRemoteDataSource _dataSource;

  const NotificationsRepositoryImpl(this._dataSource);

  @override
  Future<List<NotificationEntity>> getNotifications() async {
    // Returns the deserialized list from the API.
    // AppException subtypes propagate up to the cubit's catch block.
    return _dataSource.getNotifications();
  }
}

=======
import '../models/notification_model.dart';

class NotificationsRepositoryImpl implements NotificationsRepository {
  @override
  Future<List<NotificationEntity>> getNotifications() async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    return [
      NotificationModel(
        id: '1',
        title: 'Critical Alert Triggered',
        message: 'DDoS attack detected at 10:05 AM from 192.168.1.105.',
        time: '10:06 AM',
        type: 'Alert',
      ),
      NotificationModel(
        id: '2',
        title: 'Unauthorized Access Attempt',
        message: 'Failed login attempts exceeded threshold for user admin.',
        time: '09:45 AM',
        type: 'Alert',
      ),
      NotificationModel(
        id: '3',
        title: 'System Health Check',
        message: 'Scheduled system scan completed successfully. No issues found.',
        time: '09:00 AM',
        type: 'System',
      ),
      NotificationModel(
        id: '4',
        title: 'New Login Detected',
        message: 'Login from unrecognized IP: 45.33.32.156. Please verify.',
        time: '08:30 AM',
        type: 'Login',
      ),
      NotificationModel(
        id: '5',
        title: 'Malware Quarantined',
        message: 'Malware detected on host 172.16.0.8 has been quarantined.',
        time: '07:55 AM',
        type: 'Alert',
      ),
    ];
  }
}
>>>>>>> 8d0ca86b8a80d6500e843b627a71fc382186387d
