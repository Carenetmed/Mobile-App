import 'package:app_t/core/constants/navigators/routeName.dart';
import 'package:app_t/features/Authentication/domain/entities/auth_failure.dart';
import 'package:app_t/features/Notifications/data/services/firebase_notification_transport.dart';
import 'package:app_t/features/Notifications/presentation/state/notification_coordinator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'dart:async';

import 'notification_test_fakes.dart';

void main() {
  testWidgets(
    'provider initialization timeout retries with a fresh transport',
    (tester) async {
      final first = _LateInitializingTransport();
      final second = FakeNotificationTransport(
        permissionValue: NotificationPermissionValue.authorized,
      );
      var creations = 0;
      final store = FakeNotificationInstallationStore();
      final coordinator = NotificationCoordinator(
        repository: FakeNotificationRepository(),
        installationStore: store,
        transportFactory: () => creations++ == 0 ? first : second,
        navigatorKey: GlobalKey<NavigatorState>(),
        providerTimeout: const Duration(milliseconds: 10),
      );
      addTearDown(coordinator.dispose);

      final initialization = coordinator.initialize();
      await tester.pump(const Duration(milliseconds: 11));
      await initialization;

      expect(coordinator.initialized, isFalse);
      expect(coordinator.permission, NotificationPermissionValue.notDetermined);
      expect(first.disposeCalls, 1);

      final retryA = coordinator.synchronizePermission();
      final retryB = coordinator.synchronizePermission();
      await Future.wait([retryA, retryB]);
      expect(coordinator.initialized, isTrue);
      expect(coordinator.permission, NotificationPermissionValue.authorized);
      expect(creations, 2);
      expect(second.initializeCalls, 1);
      expect(second.disposeCalls, 0);
      await first.completeLate();
      expect(store.pendingNotification, isNull);
      expect(second.permissionRequests, 0);
      await coordinator.synchronizePermission();
      expect(second.initializeCalls, 1);
    },
  );

  testWidgets('throwing transport factory can recover on a later retry', (
    tester,
  ) async {
    final transport = FakeNotificationTransport();
    var attempts = 0;
    final coordinator = NotificationCoordinator(
      repository: FakeNotificationRepository(),
      installationStore: FakeNotificationInstallationStore(),
      transportFactory: () {
        if (attempts++ == 0) throw StateError('Provider unavailable');
        return transport;
      },
      navigatorKey: GlobalKey<NavigatorState>(),
    );
    addTearDown(coordinator.dispose);
    await coordinator.initialize();
    expect(coordinator.initialized, isFalse);
    await coordinator.synchronizePermission();
    expect(coordinator.initialized, isTrue);
    expect(attempts, 2);
    expect(transport.initializeCalls, 1);
    expect(transport.permissionRequests, 0);
  });

  testWidgets('disposed coordinator never creates a replacement transport', (
    tester,
  ) async {
    var creations = 0;
    final coordinator = NotificationCoordinator(
      repository: FakeNotificationRepository(),
      installationStore: FakeNotificationInstallationStore(),
      transportFactory: () {
        creations++;
        return FakeNotificationTransport();
      },
      navigatorKey: GlobalKey<NavigatorState>(),
    );
    coordinator.dispose();
    expect(coordinator.pushConfigured, isFalse);
    await coordinator.initialize();
    await coordinator.synchronizePermission();
    await coordinator.openPermissionSettings();
    expect(creations, 0);
  });

  testWidgets('late permission result cannot update a disposed coordinator', (
    tester,
  ) async {
    final transport = _HeldPermissionTransport();
    final coordinator = _coordinator(
      FakeNotificationRepository(),
      FakeNotificationInstallationStore(),
      transport,
    );
    await coordinator.initialize();
    final request = coordinator.requestPermission();
    await tester.pump();
    coordinator.dispose();
    transport.result.complete(NotificationPermissionValue.authorized);
    await request;
    expect(coordinator.permission, NotificationPermissionValue.notDetermined);
  });

  testWidgets(
    'late failed-attempt cleanup cannot retire a recovered transport',
    (tester) async {
      final first = _SlowCleanupTransport();
      final second = FakeNotificationTransport();
      final store = FakeNotificationInstallationStore();
      var attempts = 0;
      final coordinator = NotificationCoordinator(
        repository: FakeNotificationRepository(),
        installationStore: store,
        transportFactory: () => attempts++ == 0 ? first : second,
        navigatorKey: GlobalKey<NavigatorState>(),
        providerTimeout: const Duration(milliseconds: 10),
      );
      addTearDown(coordinator.dispose);
      final initialization = coordinator.initialize();
      await tester.pump(const Duration(milliseconds: 11));
      await tester.pump(const Duration(milliseconds: 11));
      await initialization;
      await coordinator.synchronizePermission();
      expect(coordinator.initialized, isTrue);
      first.cleanup.complete();
      await first.completeLate();
      await tester.pump();
      expect(second.disposeCalls, 0);
      expect(store.pendingNotification, isNull);
      await second.tapCallback!('current');
      expect(store.pendingNotification, 'current');
    },
  );

  testWidgets('registers one installation with bounded non-secret metadata', (
    tester,
  ) async {
    final repository = FakeNotificationRepository()..unread = 4;
    final store = FakeNotificationInstallationStore();
    final transport = FakeNotificationTransport();
    final coordinator = _coordinator(repository, store, transport);
    addTearDown(coordinator.dispose);

    await coordinator.initialize();
    await coordinator.onAuthenticatedSession(notificationTestSession());
    await _pumpUntil(
      tester,
      () =>
          repository.registrationPayloads.length == 1 &&
          coordinator.unreadCount == 4,
    );

    expect(transport.initializeCalls, 1);
    expect(repository.registrationPayloads, hasLength(1));
    expect(repository.registrationPayloads.single, <String, dynamic>{
      'installationId': store.id,
      'bindingGeneration': '1',
      'platform': 'ANDROID',
      'endpoint': 'fcm-token',
      'endpointKind': 'FCM_REGISTRATION_TOKEN',
      'appId': 'com.carenet.app',
      'appVersion': '1.0.0+1',
      'locale': 'en_NG',
      'permissionState': 'NOT_DETERMINED',
    });
    expect(repository.registrationPayloads.single, isNot(contains('timezone')));
    expect(store.boundUser, 'user-1');
    expect(coordinator.unreadCount, 4);
  });

  testWidgets(
    'account change clears old pending tap and isolates unread state',
    (tester) async {
      final repository = FakeNotificationRepository()..unread = 7;
      final store =
          FakeNotificationInstallationStore()
            ..boundUser = 'user-1'
            ..pendingNotification = 'old-user-notification';
      final coordinator = _coordinator(
        repository,
        store,
        FakeNotificationTransport(),
      );

      repository.session = notificationTestSession(userId: 'user-2');
      await coordinator.onAuthenticatedSession(repository.session);
      await _pumpUntil(
        tester,
        () => store.boundUser == 'user-2' && coordinator.unreadCount == 7,
      );

      expect(store.pendingNotification, isNull);
      expect(store.boundUser, 'user-2');
      expect(coordinator.unreadCount, 7);
    },
  );

  testWidgets('logout unbinds the exact installation and clears local state', (
    tester,
  ) async {
    final repository = FakeNotificationRepository()..unread = 2;
    final store = FakeNotificationInstallationStore();
    final session = notificationTestSession();
    final coordinator = _coordinator(
      repository,
      store,
      FakeNotificationTransport(),
    );
    await coordinator.onAuthenticatedSession(session);
    store.pendingNotification = 'notification-1';

    await coordinator.beforeLogout(session);

    expect(repository.removedInstallations, <String>[store.id]);
    expect(store.boundUser, isNull);
    expect(store.pendingNotification, isNull);
    expect(coordinator.unreadCount, 0);
  });

  testWidgets('owned appointment tap opens only the authoritative route', (
    tester,
  ) async {
    final navigatorKey = GlobalKey<NavigatorState>();
    final repository = FakeNotificationRepository(
      items: [
        notificationTestItem(
          id: 'notification-appointment',
          entityId: 'appointment-42',
        ),
      ],
    );
    final coordinator = _coordinator(
      repository,
      FakeNotificationInstallationStore(),
      FakeNotificationTransport(),
      navigatorKey: navigatorKey,
    );
    await tester.pumpWidget(_routingApp(navigatorKey));
    await coordinator.onAuthenticatedSession(repository.session);
    await coordinator.markNavigationReady();

    await coordinator.handleTap('notification-appointment');
    await tester.pumpAndSettle();

    expect(find.text('appointment:appointment-42'), findsOneWidget);
    expect(repository.markedRead, <String>['notification-appointment']);
  });

  testWidgets('unknown route code fails closed to the authenticated inbox', (
    tester,
  ) async {
    final navigatorKey = GlobalKey<NavigatorState>();
    final repository = FakeNotificationRepository(
      items: [
        notificationTestItem(
          id: 'notification-unknown',
          routeCode: 'UNTRUSTED_ROUTE',
          entityId: 'opaque-1',
        ),
      ],
    );
    final coordinator = _coordinator(
      repository,
      FakeNotificationInstallationStore(),
      FakeNotificationTransport(),
      navigatorKey: navigatorKey,
    );
    await tester.pumpWidget(_routingApp(navigatorKey));
    await coordinator.onAuthenticatedSession(repository.session);
    await coordinator.markNavigationReady();

    await coordinator.handleTap('notification-unknown');
    await tester.pumpAndSettle();

    expect(find.text('notification-inbox'), findsOneWidget);
    expect(find.textContaining('opaque-1'), findsNothing);
  });

  testWidgets('tap is retained until session and navigator are available', (
    tester,
  ) async {
    final navigatorKey = GlobalKey<NavigatorState>();
    final store = FakeNotificationInstallationStore();
    final repository = FakeNotificationRepository(
      items: [
        notificationTestItem(id: 'cold-tap', entityId: 'appointment-cold'),
      ],
    );
    final coordinator = _coordinator(
      repository,
      store,
      FakeNotificationTransport(),
      navigatorKey: navigatorKey,
    );

    await coordinator.handleTap('cold-tap');
    expect(store.pendingNotification, 'cold-tap');

    await tester.pumpWidget(_routingApp(navigatorKey));
    await coordinator.onAuthenticatedSession(repository.session);
    await tester.pumpAndSettle();

    expect(store.pendingNotification, 'cold-tap');
    expect(find.text('home'), findsOneWidget);

    await coordinator.markNavigationReady();
    await tester.pumpAndSettle();

    expect(store.pendingNotification, isNull);
    expect(find.text('appointment:appointment-cold'), findsOneWidget);
  });

  testWidgets('recoverable tap failure preserves intent for session retry', (
    tester,
  ) async {
    final navigatorKey = GlobalKey<NavigatorState>();
    final store = FakeNotificationInstallationStore();
    final repository = FakeNotificationRepository(
        items: [
          notificationTestItem(id: 'retry-tap', entityId: 'appointment-retry'),
        ],
      )
      ..notificationFailure = const AuthFailure(
        type: AuthFailureType.unauthorized,
        message: 'Session refresh is still in progress.',
        statusCode: 401,
      );
    final coordinator = _coordinator(
      repository,
      store,
      FakeNotificationTransport(),
      navigatorKey: navigatorKey,
    );

    await tester.pumpWidget(_routingApp(navigatorKey));
    await coordinator.onAuthenticatedSession(repository.session);
    await coordinator.markNavigationReady();
    await coordinator.handleTap('retry-tap');
    await tester.pumpAndSettle();

    expect(store.pendingNotification, 'retry-tap');
    expect(find.text('home'), findsOneWidget);

    repository.notificationFailure = null;
    await coordinator.onAuthenticatedSession(repository.session);
    await tester.pumpAndSettle();

    expect(store.pendingNotification, isNull);
    expect(find.text('appointment:appointment-retry'), findsOneWidget);
  });
}

class _LateInitializingTransport extends FakeNotificationTransport {
  final Completer<void> initialization = Completer<void>();
  NotificationTapCallback? _lateTap;

  @override
  Future<void> initialize({
    required ForegroundNotificationAuthorization onForegroundMessage,
    required NotificationTapCallback onTap,
    required Future<void> Function() onTokenRefresh,
  }) {
    initializeCalls++;
    foregroundCallback = onForegroundMessage;
    _lateTap = onTap;
    tokenCallback = onTokenRefresh;
    return initialization.future;
  }

  Future<void> completeLate() async {
    initialization.complete();
    await _lateTap?.call('stale');
  }
}

class _SlowCleanupTransport extends _LateInitializingTransport {
  final cleanup = Completer<void>();

  @override
  Future<void> dispose() {
    disposeCalls++;
    return cleanup.future;
  }
}

class _HeldPermissionTransport extends FakeNotificationTransport {
  final result = Completer<NotificationPermissionValue>();

  @override
  Future<NotificationPermissionValue> requestPermission() => result.future;
}

NotificationCoordinator _coordinator(
  FakeNotificationRepository repository,
  FakeNotificationInstallationStore store,
  FakeNotificationTransport transport, {
  GlobalKey<NavigatorState>? navigatorKey,
}) {
  return NotificationCoordinator(
    repository: repository,
    installationStore: store,
    transport: transport,
    navigatorKey: navigatorKey ?? GlobalKey<NavigatorState>(),
    metadataLoader:
        () async => const NotificationDeviceMetadata(
          platform: 'ANDROID',
          appId: 'com.carenet.app',
          appVersion: '1.0.0+1',
          locale: 'en_NG',
        ),
  );
}

Widget _routingApp(GlobalKey<NavigatorState> navigatorKey) {
  return MaterialApp(
    navigatorKey: navigatorKey,
    home: const Scaffold(body: Text('home')),
    onGenerateRoute:
        (settings) => MaterialPageRoute<void>(
          settings: settings,
          builder:
              (_) => Scaffold(
                body: Text(switch (settings.name) {
                  RouteName.appointmentDetail =>
                    'appointment:${settings.arguments}',
                  RouteName.notification => 'notification-inbox',
                  _ => 'other-route',
                }),
              ),
        ),
  );
}

Future<void> _pumpUntil(WidgetTester tester, bool Function() predicate) async {
  for (var attempt = 0; attempt < 400 && !predicate(); attempt++) {
    await tester.pump(const Duration(milliseconds: 5));
  }
  expect(predicate(), isTrue);
}
