import 'dart:async';

import 'package:app_t/features/Authentication/data/models/auth_session_model.dart';
import 'package:app_t/core/constants/navigators/routeName.dart';
import 'package:app_t/features/Notifications/data/services/firebase_notification_transport.dart';
import 'package:app_t/features/Notifications/domain/entities/notification_models.dart';
import 'package:app_t/features/Notifications/presentation/state/notification_coordinator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'notification_test_fakes.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('coordinator disposal retires its transport', () {
    final transport = FakeNotificationTransport(configured: false);
    final coordinator = _coordinator(
      FakeNotificationRepository(),
      FakeNotificationInstallationStore(),
      transport: transport,
    );
    coordinator.dispose();
    expect(transport.disposeCalls, 1);
  });

  test(
    'foreground notification is displayed only for a backend-owned ID',
    () async {
      final repository = FakeNotificationRepository();
      final transport = FakeNotificationTransport();
      final coordinator = _coordinator(
        repository,
        FakeNotificationInstallationStore(),
        transport: transport,
      );
      addTearDown(coordinator.dispose);
      await coordinator.initialize();

      expect(await transport.foregroundCallback!('not-bound'), isFalse);
      await coordinator.onAuthenticatedSession(repository.session);
      repository.notificationsById['owned-id'] = notificationTestItem(
        id: 'owned-id',
      );
      expect(await transport.foregroundCallback!('owned-id'), isTrue);
      expect(await transport.foregroundCallback!('foreign-id'), isFalse);
    },
  );

  test(
    'foreground lookup completing after account switch is rejected',
    () async {
      final repository = _HeldForegroundRepository();
      final transport = FakeNotificationTransport();
      final coordinator = _coordinator(
        repository,
        FakeNotificationInstallationStore(),
        transport: transport,
      );
      addTearDown(coordinator.dispose);
      await coordinator.initialize();
      await coordinator.onAuthenticatedSession(repository.session);

      final authorization = transport.foregroundCallback!('owned-id');
      await repository.started.future;
      repository.session = notificationTestSession(userId: 'user-2');
      await coordinator.onAuthenticatedSession(repository.session);
      repository.result.complete(notificationTestItem(id: 'owned-id'));
      expect(await authorization, isFalse);
      expect(transport.clearDisplayedCalls, greaterThan(0));
    },
  );

  testWidgets('disposed initialization cannot attach provider lifecycle', (
    tester,
  ) async {
    final transport = _HeldInitializationTransport();
    final coordinator = NotificationCoordinator(
      repository: FakeNotificationRepository(),
      installationStore: FakeNotificationInstallationStore(),
      transport: transport,
      navigatorKey: GlobalKey<NavigatorState>(),
    );
    final initialization = coordinator.initialize();
    await transport.started.future;
    coordinator.dispose();
    transport.release.complete();
    await initialization;
    expect(transport.permissionCalls, 0);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump();
    expect(transport.permissionCalls, 0);
  });

  testWidgets('late tap cannot open the previous account destination', (
    tester,
  ) async {
    final repository = _HeldTapRepository();
    final navigatorKey = GlobalKey<NavigatorState>();
    final coordinator = NotificationCoordinator(
      repository: repository,
      installationStore: FakeNotificationInstallationStore(),
      transport: FakeNotificationTransport(configured: false),
      navigatorKey: navigatorKey,
    );
    addTearDown(coordinator.dispose);
    await tester.pumpWidget(
      MaterialApp(
        navigatorKey: navigatorKey,
        home: const Scaffold(body: Text('Home')),
        onGenerateRoute:
            (settings) => MaterialPageRoute<void>(
              settings: settings,
              builder: (_) => Scaffold(body: Text(settings.name ?? 'Other')),
            ),
      ),
    );
    await coordinator.onAuthenticatedSession(repository.session);
    await coordinator.markNavigationReady();
    final tap = coordinator.handleTap('old-notification');
    await repository.started.future;
    repository.session = notificationTestSession(userId: 'user-2');
    await coordinator.onAuthenticatedSession(repository.session);
    repository.result.complete(notificationTestItem(id: 'old-notification'));
    await tap;
    await tester.pumpAndSettle();
    expect(repository.markedRead, isEmpty);
    expect(find.text(RouteName.appointmentDetail), findsNothing);
    expect(find.text('Home'), findsOneWidget);
  });

  test('late logout cleanup preserves the new account binding', () async {
    final repository = _HeldRemovalRepository();
    final store = FakeNotificationInstallationStore();
    final transport = FakeNotificationTransport();
    final coordinator = _coordinator(repository, store, transport: transport);
    addTearDown(coordinator.dispose);
    await coordinator.initialize();
    final firstSession = repository.session;
    await coordinator.onAuthenticatedSession(firstSession);
    await store.bindUser(firstSession.user.id);
    repository.notificationsById['late-id'] = notificationTestItem(
      id: 'late-id',
    );
    final logout = coordinator.beforeLogout(firstSession);
    await repository.started.future;
    expect(await transport.foregroundCallback!('late-id'), isFalse);
    repository.session = notificationTestSession(userId: 'user-2');
    await coordinator.onAuthenticatedSession(repository.session);
    await store.bindUser(repository.session.user.id);
    store.pendingNotification = 'user-2-notification';
    repository.release.complete();
    await logout;
    expect(store.boundUser, 'user-2');
    expect(store.pendingNotification, 'user-2-notification');
  });

  test(
    'logout does not wait for a stalled local notification cleanup',
    () async {
      final repository = FakeNotificationRepository();
      final transport = _HeldNotificationCleanupTransport();
      final coordinator = _coordinator(
        repository,
        FakeNotificationInstallationStore(),
        transport: transport,
      );
      addTearDown(() async {
        if (!transport.release.isCompleted) transport.release.complete();
        coordinator.dispose();
      });
      await coordinator.initialize();
      final session = repository.session;
      await coordinator.onAuthenticatedSession(session);

      await coordinator
          .beforeLogout(session)
          .timeout(const Duration(milliseconds: 100));

      expect(transport.clearDisplayedCalls, greaterThan(0));
      expect(await transport.foregroundCallback!('late-id'), isFalse);
    },
  );

  test('late account deletion preserves the new account binding', () async {
    final repository = FakeNotificationRepository();
    final store = FakeNotificationInstallationStore();
    final coordinator = _coordinator(repository, store);
    addTearDown(coordinator.dispose);
    final firstSession = repository.session;
    await coordinator.onAuthenticatedSession(firstSession);
    repository.session = notificationTestSession(userId: 'user-2');
    await coordinator.onAuthenticatedSession(repository.session);
    await store.bindUser(repository.session.user.id);
    store.pendingNotification = 'user-2-notification';
    await coordinator.afterAccountDeletion(firstSession);
    expect(store.boundUser, 'user-2');
    expect(store.pendingNotification, 'user-2-notification');
  });

  test('new account registers after an older registration completes', () async {
    final repository = _HeldRegistrationRepository();
    final store = FakeNotificationInstallationStore();
    final coordinator = NotificationCoordinator(
      repository: repository,
      installationStore: store,
      transport: FakeNotificationTransport(),
      navigatorKey: GlobalKey<NavigatorState>(),
      metadataLoader:
          () async => const NotificationDeviceMetadata(
            platform: 'ANDROID',
            appId: 'com.carenet.app.staging',
            appVersion: '1.0.0+1',
            locale: 'en_NG',
          ),
    );
    addTearDown(coordinator.dispose);
    final first = coordinator.onAuthenticatedSession(repository.session);
    await repository.started.future;
    repository.session = notificationTestSession(userId: 'user-2');
    final second = coordinator.onAuthenticatedSession(repository.session);
    repository.release.complete();
    await Future.wait([first, second]);
    await _waitUntil(() => repository.owners.length == 2);
    expect(repository.owners, ['user-1', 'user-2']);
    expect(store.boundUser, 'user-2');
  });

  test('late unread response is ignored after disposal', () async {
    final repository = _HeldUnreadRepository();
    final coordinator = NotificationCoordinator(
      repository: repository,
      installationStore: FakeNotificationInstallationStore(),
      transport: FakeNotificationTransport(configured: false),
      navigatorKey: GlobalKey<NavigatorState>(),
    );
    await coordinator.onAuthenticatedSession(repository.session);
    repository.pending = Completer<int>();
    final refresh = coordinator.refreshUnreadCount();
    await repository.started.future;
    coordinator.dispose();
    repository.pending!.complete(99);
    await refresh;
    expect(coordinator.unreadCount, 0);
  });

  test('late unread response cannot replace the new account count', () async {
    final repository = _HeldUnreadRepository();
    final coordinator = NotificationCoordinator(
      repository: repository,
      installationStore: FakeNotificationInstallationStore(),
      transport: FakeNotificationTransport(configured: false),
      navigatorKey: GlobalKey<NavigatorState>(),
    );
    addTearDown(coordinator.dispose);
    await coordinator.onAuthenticatedSession(repository.session);

    repository.pending = Completer<int>();
    final oldRefresh = coordinator.refreshUnreadCount();
    await repository.started.future;
    repository.session = notificationTestSession(userId: 'user-2');
    repository.unread = 2;
    final held = repository.pending!;
    repository.pending = null;
    await coordinator.onAuthenticatedSession(repository.session);
    await _waitUntil(() => coordinator.unreadCount == 2);
    expect(coordinator.unreadCount, 2);

    held.complete(99);
    await oldRefresh;
    expect(coordinator.unreadCount, 2);
  });
}

Future<void> _waitUntil(bool Function() predicate) async {
  final deadline = DateTime.now().add(const Duration(seconds: 2));
  while (!predicate() && DateTime.now().isBefore(deadline)) {
    await Future<void>.delayed(const Duration(milliseconds: 5));
  }
  expect(predicate(), isTrue);
}

class _HeldInitializationTransport extends FakeNotificationTransport {
  final started = Completer<void>();
  final release = Completer<void>();
  int permissionCalls = 0;

  @override
  Future<void> initialize({
    required ForegroundNotificationAuthorization onForegroundMessage,
    required NotificationTapCallback onTap,
    required Future<void> Function() onTokenRefresh,
  }) async {
    started.complete();
    await release.future;
  }

  @override
  Future<NotificationPermissionValue> permission() async {
    permissionCalls++;
    return super.permission();
  }
}

class _HeldUnreadRepository extends FakeNotificationRepository {
  Completer<int>? pending;
  final started = Completer<void>();

  @override
  Future<int> unreadCount() {
    final held = pending;
    if (held == null) return super.unreadCount();
    if (!started.isCompleted) started.complete();
    return held.future;
  }
}

NotificationCoordinator _coordinator(
  FakeNotificationRepository repository,
  FakeNotificationInstallationStore store, {
  FakeNotificationTransport? transport,
}) => NotificationCoordinator(
  repository: repository,
  installationStore: store,
  transport: transport ?? FakeNotificationTransport(configured: false),
  navigatorKey: GlobalKey<NavigatorState>(),
);

class _HeldRemovalRepository extends FakeNotificationRepository {
  final started = Completer<void>();
  final release = Completer<void>();

  @override
  Future<void> removeInstallation({
    required AuthSessionModel session,
    required String installationId,
  }) async {
    started.complete();
    await release.future;
  }
}

class _HeldTapRepository extends FakeNotificationRepository {
  final started = Completer<void>();
  final result = Completer<CareNotification>();

  @override
  Future<CareNotification> notification(String id) {
    if (!started.isCompleted) started.complete();
    return result.future;
  }
}

class _HeldForegroundRepository extends FakeNotificationRepository {
  final started = Completer<void>();
  final result = Completer<CareNotification>();

  @override
  Future<CareNotification> notification(String id) {
    if (!started.isCompleted) started.complete();
    return result.future;
  }
}

class _HeldRegistrationRepository extends FakeNotificationRepository {
  final started = Completer<void>();
  final release = Completer<void>();
  final owners = <String>[];

  @override
  Future<void> registerInstallation({
    required AuthSessionModel session,
    required Map<String, dynamic> payload,
  }) async {
    owners.add(session.user.id);
    if (owners.length == 1) {
      started.complete();
      await release.future;
    }
  }
}

class _HeldNotificationCleanupTransport extends FakeNotificationTransport {
  final release = Completer<void>();

  @override
  Future<void> clearDisplayedNotifications() async {
    clearDisplayedCalls++;
    await release.future;
  }
}
