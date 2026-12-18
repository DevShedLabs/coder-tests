// Dart language test: records, sealed classes, extensions, async, and patterns.
sealed class Lookup<T> {
  const Lookup();
}

final class Found<T> extends Lookup<T> {
  const Found(this.value);
  final T value;
}

final class Missing<T> extends Lookup<T> {
  const Missing(this.message);
  final String message;
}

extension StringLabels on String {
  String get titleCase => isEmpty ? this : '${this[0].toUpperCase()}${substring(1)}';
}

Future<Lookup<String>> findUser(List<({int id, String name})> users, int id) async {
  for (final user in users) {
    if (user.id == id) return Found(user.name);
  }
  return const Missing('user not found');
}

String describe(Lookup<String> result) => switch (result) {
      Found(value: final value) => 'Found: ${value.titleCase}',
      Missing(message: final message) => 'Missing: $message',
    };

Future<void> main() async {
  final users = <({int id, String name})>[
    (id: 1, name: 'alice'),
    (id: 2, name: 'bob'),
    (id: 3, name: 'carol'),
  ];
  final results = await Future.wait([
    findUser(users, 1),
    findUser(users, 99),
  ]);

  assert(describe(results[0]) == 'Found: Alice');
  assert(describe(results[1]) == 'Missing: user not found');
  print(results.map(describe).join('\n'));
}
