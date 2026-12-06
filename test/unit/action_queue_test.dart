import 'package:acoustic_sense/core/network/api_exception.dart';
import 'package:acoustic_sense/core/offline/action_queue.dart';
import 'package:acoustic_sense/core/storage/key_value_store.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late MemoryKeyValueStore kv;
  late ActionQueue q;

  setUp(() {
    kv = MemoryKeyValueStore();
    q = ActionQueue(kv);
  });

  test('enqueue persists in order and survives a new instance', () async {
    await q.enqueue(PendingActionType.acknowledgeAlert, targetId: 'A-1');
    await q.enqueue(PendingActionType.markNotificationRead, targetId: 'N-1');
    final again = ActionQueue(kv);
    expect(again.pending.map((a) => a.targetId), ['A-1', 'N-1']);
  });

  test('duplicates collapse; mark-all supersedes single mark-read', () async {
    await q.enqueue(PendingActionType.acknowledgeAlert, targetId: 'A-1');
    await q.enqueue(PendingActionType.acknowledgeAlert, targetId: 'A-1');
    await q.enqueue(PendingActionType.markNotificationRead, targetId: 'N-1');
    await q.enqueue(PendingActionType.markNotificationRead, targetId: 'N-2');
    await q.enqueue(PendingActionType.markAllNotificationsRead);
    expect(q.pending.map((a) => a.type), [
      PendingActionType.acknowledgeAlert,
      PendingActionType.markAllNotificationsRead,
    ]);
  });

  test(
    'replay: success removed, rejection dropped with message, network stops',
    () async {
      await q.enqueue(PendingActionType.acknowledgeAlert, targetId: 'A-1');
      await q.enqueue(PendingActionType.acknowledgeAlert, targetId: 'A-2');
      await q.enqueue(PendingActionType.acknowledgeAlert, targetId: 'A-3');
      await q.enqueue(PendingActionType.markNotificationRead, targetId: 'N-9');

      final executed = <String?>[];
      final report = await q.replay((a) async {
        executed.add(a.targetId);
        if (a.targetId == 'A-2') {
          throw const ApiException(ApiErrorKind.conflict, statusCode: 409);
        }
        if (a.targetId == 'A-3') throw const ApiException.network();
      });

      expect(executed, ['A-1', 'A-2', 'A-3']);
      expect(report.succeeded.map((a) => a.targetId), ['A-1']);
      expect(report.rejected.single.action.targetId, 'A-2');
      expect(
        report.rejected.single.message,
        contains('someone else already updated it'),
      );
      expect(report.remaining, 2);
      expect(q.pending.map((a) => a.targetId), ['A-3', 'N-9']);

      final second = await q.replay((_) async {});
      expect(second.succeeded.length, 2);
      expect(q.pending, isEmpty);
    },
  );

  test('server errors (5xx) keep the action for a later retry', () async {
    await q.enqueue(PendingActionType.acknowledgeAlert, targetId: 'A-1');
    final r = await q.replay(
      (_) async =>
          throw const ApiException(ApiErrorKind.server, statusCode: 503),
    );
    expect(r.remaining, 1);
    expect(q.length, 1);
  });

  test('only simple write actions are representable (no destructive admin actions)', () {
    expect(PendingActionType.values.map((t) => t.name), [
      'acknowledgeAlert',
      'markNotificationRead',
      'markAllNotificationsRead',
    ]);
  });
}
