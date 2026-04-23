import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:threateye/config/router/route_names.dart';
import '../../data/repositories/notifications_repository_impl.dart';
import '../../domain/usecases/get_notifications_usecase.dart';
import '../cubit/notifications_cubit.dart';
import '../cubit/notifications_state.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NotificationsCubit(
        getNotificationsUseCase: GetNotificationsUseCase(
          NotificationsRepositoryImpl(),
        ),
      )..loadNotifications(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Notifications'),
        ),
        body: BlocBuilder<NotificationsCubit, NotificationsState>(
          builder: (context, state) {
            if (state is NotificationsLoading) {
              return const Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 12),
                    Text('Loading notifications...'),
                  ],
                ),
              );
            } else if (state is NotificationsLoaded) {
              if (state.notifications.isEmpty) {
                return const Center(
                  child: Text('No notifications found.'),
                );
              }
              return ListView.builder(
                itemCount: state.notifications.length,
                itemBuilder: (context, index) {
                  final notification = state.notifications[index];
                  final isAlert = notification.type == 'Alert';
                  return Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    child: ListTile(
                      onTap: () {
                        Navigator.pushNamed(context, RouteNames.alerts);
                      },
                      leading: Icon(
                        isAlert
                            ? Icons.warning_amber_rounded
                            : Icons.info_outline,
                        color: isAlert ? Colors.orange : Colors.blueGrey,
                      ),
                      title: Text(notification.title),
                      subtitle: Text(notification.message),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            notification.time,
                            style: const TextStyle(fontSize: 11),
                          ),
                          const SizedBox(height: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: isAlert
                                  ? Colors.orange.withOpacity(0.15)
                                  : Colors.blueGrey.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              notification.type,
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                                color: isAlert ? Colors.orange : Colors.blueGrey,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            } else if (state is NotificationsError) {
              return const Center(
                child: Text('Something went wrong. Please try again.'),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
