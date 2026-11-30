import 'dart:io';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:material_ui/material_ui.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:piantala/core/theme/piantala_theme.dart';
import 'package:piantala/presentation/providers/scheduling_providers.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

abstract class NotifChannel {
  static const urgent = 'urgent';
  static const dailyReminder = 'daily_reminder';
}

const _kDailyReminderId = 0;

int plantNotifId(String plantId) => plantId.hashCode.abs() % 2147483647;

class NotificationService {
  NotificationService._();
  static final NotificationService instance = NotificationService._();

  final _plugin = FlutterLocalNotificationsPlugin();
  bool _initialized = false;
  void Function(String plantId)? onNotificationTap;

  Future<void> initialize() async {
    if (_initialized) return;
    tz.initializeTimeZones();
    try {
      final localTimezone = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(localTimezone.identifier));
    } catch (error) {
      debugPrint('Unable to set local timezone: $error');
    }

    const settings = InitializationSettings(
      android: AndroidInitializationSettings('ic_stat_plant'),
      iOS: DarwinInitializationSettings(
        requestAlertPermission: false,
        requestBadgePermission: false,
        requestSoundPermission: false,
      ),
    );
    await _plugin.initialize(
      settings: settings,
      onDidReceiveNotificationResponse: _onTap,
      onDidReceiveBackgroundNotificationResponse: _onBackgroundTap,
    );
    if (Platform.isAndroid) {
      final android = _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
      await android?.createNotificationChannel(
        const AndroidNotificationChannel(
          NotifChannel.urgent,
          'Piante urgenti',
          description: 'Notifiche per piante da innaffiare',
          importance: Importance.high,
        ),
      );
      await android?.createNotificationChannel(
        const AndroidNotificationChannel(
          NotifChannel.dailyReminder,
          'Promemoria giornaliero',
          description: 'Promemoria per le piante da innaffiare',
        ),
      );
    }
    _initialized = true;
  }

  Future<bool> arePermissionsGranted() async {
    if (Platform.isAndroid) {
      return (await Permission.notification.status).isGranted;
    }
    final iosPermissions = await _plugin
        .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin>()
        ?.checkPermissions();
    return iosPermissions?.isEnabled ?? false;
  }

  Future<bool> requestPermissions() async {
    if (Platform.isAndroid) {
      return (await Permission.notification.request()).isGranted;
    }
    return await _plugin
        .resolvePlatformSpecificImplementation<
        IOSFlutterLocalNotificationsPlugin>()
        ?.requestPermissions(alert: true, badge: true, sound: true) ??
        false;
  }

  Future<void> syncAllNotificationsFromSchedule({
    required List<PlantSchedulingInfo> schedulingInfos,
    required int hour,
    required int minute,
  }) async {
    final now = tz.TZDateTime.now(tz.local);
    final today = tz.TZDateTime(tz.local, now.year, now.month, now.day);
    for (var i = 0; i < 14; i++) {
      final date = today.add(Duration(days: i));
      final scheduled = tz.TZDateTime(
        tz.local,
        date.year,
        date.month,
        date.day,
        hour,
        minute,
      );
      if (scheduled.isBefore(now)) {
        await _plugin.cancel(id: _kDailyReminderId + i);
        continue;
      }
      // Conta le piante da innaffiare entro la fine di quel giorno, comprese
      // quelle già scadute e non ancora innaffiate.
      final endOfDay = tz.TZDateTime(
        tz.local,
        date.year,
        date.month,
        date.day + 1,
      );
      final waterCount = schedulingInfos
          .where((info) => info.nextWateringAt.isBefore(endOfDay))
          .length;
      final fertilizeCount = schedulingInfos
          .where(
            (info) =>
                info.cultivationMethod != 'hydro' &&
                info.nextFertilizingAt.isBefore(endOfDay),
          )
          .length;
      if (waterCount == 0 && fertilizeCount == 0) {
        await _plugin.cancel(id: _kDailyReminderId + i);
        continue;
      }
      final message = _dailyMessage(waterCount, fertilizeCount);
      await _plugin.zonedSchedule(
        id: _kDailyReminderId + i,
        title: message.title,
        body: message.body,
        scheduledDate: scheduled,
        notificationDetails: const NotificationDetails(
          android: AndroidNotificationDetails(
            NotifChannel.dailyReminder,
            'Promemoria giornaliero',
            channelDescription: 'Promemoria per le piante da innaffiare',
            icon: 'ic_stat_plant',
            color: PiantalaTheme.notificationAccent,
          ),
        ),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        payload: 'daily_reminder',
      );
    }

    final activeIds = schedulingInfos.map((info) => plantNotifId(info.plantId));
    for (final info in schedulingInfos) {
      final next = tz.TZDateTime.from(info.nextWateringAt, tz.local);
      final urgent = tz.TZDateTime(
        tz.local,
        next.year,
        next.month,
        next.day,
        10,
      ).add(const Duration(days: 2));
      if (urgent.isBefore(now)) continue;
      final body = info.cultivationMethod == 'hydro'
          ? 'È ora di controllare l’acqua di ${info.plantName}.'
          : '${info.plantName} ha bisogno di acqua.';
      await _plugin.zonedSchedule(
        id: plantNotifId(info.plantId),
        title: info.cultivationMethod == 'hydro'
            ? 'Controlla l’acqua'
            : '🌵 ${info.plantName} ha sete!',
        body: body,
        scheduledDate: urgent,
        notificationDetails: const NotificationDetails(
          android: AndroidNotificationDetails(
            NotifChannel.urgent,
            'Piante urgenti',
            channelDescription: 'Notifiche per piante da innaffiare',
            importance: Importance.high,
            priority: Priority.high,
            icon: 'ic_stat_plant',
            color: PiantalaTheme.notificationAccent,
          ),
        ),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        payload: info.plantId,
      );
    }

    final pending = await _plugin.pendingNotificationRequests();
    debugPrint(
      'Notifiche: ${pending.length} in coda alle $hour:'
      '${minute.toString().padLeft(2, '0')} '
      '(piante: ${schedulingInfos.length})',
    );
    for (final request in pending) {
      if (request.id >= _kDailyReminderId &&
          request.id < _kDailyReminderId + 14) {
        continue;
      }
      if (!activeIds.contains(request.id)) {
        await _plugin.cancel(id: request.id);
      }
    }
  }

  ({String title, String body}) _dailyMessage(int water, int fertilize) {
    if (fertilize == 0) {
      return (
        title: '🌿 Momento di innaffiare!',
        body: water == 1
            ? '1 pianta ha bisogno di acqua oggi.'
            : '$water piante hanno bisogno di acqua oggi.',
      );
    }
    if (water == 0) {
      return (
        title: '🌱 Momento di concimare!',
        body: fertilize == 1
            ? '1 pianta ha bisogno di concime.'
            : '$fertilize piante hanno bisogno di concime.',
      );
    }
    final waterText =
        water == 1 ? '1 pianta da innaffiare' : '$water piante da innaffiare';
    return (
      title: '🌿 Momento di curare le piante',
      body: '$waterText e $fertilize da concimare.',
    );
  }

  void _onTap(NotificationResponse response) {
    final payload = response.payload;
    if (payload != null && payload.isNotEmpty && payload != 'daily_reminder') {
      onNotificationTap?.call(payload);
    }
  }
}

@pragma('vm:entry-point')
void _onBackgroundTap(NotificationResponse response) {
  debugPrint('Background notification tap: ${response.payload}');
}
