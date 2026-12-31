import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

Database? _database;

Future<Database> getDatabase() async {
  if (_database != null) return _database!;

  _database = await openDatabase(
    join(await getDatabasesPath(), 'prm.db'),
    onCreate: (db, version) {
      return db.execute(
        'CREATE TABLE people(name TEXT, last_name TEXT, alias TEXT, birthday TEXT, current_job TEXT)',
      );
    },
    version: 1,
  );

  return _database!;
}

Future<void> insertPerson(Person person) async {
  final db = await getDatabase();
  await db.insert(
    'people',
    person.toMap(),
    conflictAlgorithm: ConflictAlgorithm.replace,
  );
}

Future<List<Person>> getPeople() async {
  final db = await getDatabase();
  final List<Map<String, Object?>> peopleMaps = await db.query('people');

  return [
    for (final {
          'name': name as String,
          'last_name': lastName as String,
          'alias': alias as String,
          'birthday': birthday as String,
          'current_job': currentJob as String,
        }
        in peopleMaps)
      Person(
        name: name,
        lastName: lastName,
        alias: alias,
        birthday: birthday,
        currentJob: currentJob,
      ),
  ];
}

class Person {
  final String name;
  final String lastName;
  final String alias;
  final String birthday;
  final String currentJob;

  Person({
    required this.name,
    required this.lastName,
    required this.alias,
    required this.birthday,
    required this.currentJob,
  });

  Map<String, Object?> toMap() {
    return {
      'name': name,
      'last_name': lastName,
      'alias': alias,
      'birthday': birthday,
      'current_job': currentJob,
    };
  }

  @override
  String toString() {
    return 'Person{name: $name, lastName: $lastName, alias: $alias, birthday: $birthday, currentJob: $currentJob}';
  }
}
