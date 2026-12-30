import 'package:material_ui/material_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final database = openDatabase(
    // Set the path to the database. Note: Using the `join` function from the
    // `path` package is best practice to ensure the path is correctly
    // constructed for each platform.
    join(await getDatabasesPath(), 'prm.db'),
    // When the database is first created, create a table to store dogs.
    onCreate: (db, version) {
      // Run the CREATE TABLE statement on the database.
      return db.execute(
        'CREATE TABLE people(name TEXT, last_name TEXT, alias TEXT, birthday TEXT, current_job TEXT)',
      );
    },
    // Set the version. This executes the onCreate function and provides a
    // path to perform database upgrades and downgrades.
    version: 1,
  );

  // Define a function that inserts dogs into the database
  Future<void> insertPerson(Person person) async {
    // Get a reference to the database.
    final db = await database;

    // Insert the Dog into the correct table. You might also specify the
    // `conflictAlgorithm` to use in case the same dog is inserted twice.
    //
    // In this case, replace any previous data.
    await db.insert(
      'people',
      person.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Create a Dog and add it to the dogs table
  var jessicaAngeles = Person(
    name: 'Jessica',
    lastName: 'Angeles',
    alias: 'Zelda',
    birthday: '1993-04-23',
    currentJob: 'Actriz de doblaje',
  );
  var luisLeonardoCarreton = Person(
    name: 'Luis Leonardo',
    lastName: 'Carretón',
    alias: 'Spider-Man (PS4)',
    birthday: '1985-08-29',
    currentJob: 'Actor de doblaje',
  );

  var rossyAguirre = Person(
    name: 'Rossy',
    lastName: 'Aguirre',
    alias: 'Akane Tendo',
    birthday: '1970-12-19',
    currentJob: 'Actriz de doblaje',
  );

  var gerardoReyero = Person(
    name: 'Gerardo',
    lastName: 'Reyero',
    alias: 'Homero Simpson',
    birthday: '1965-02-23',
    currentJob: 'Actor de doblaje',
  );

  var claudiaMotta = Person(
    name: 'Claudia',
    lastName: 'Motta',
    alias: 'Bart Simpson',
    birthday: '1977-04-06',
    currentJob: 'Actriz de doblaje',
  );

  var pepeLavastida = Person(
    name: 'José',
    lastName: 'Lavastida',
    alias: 'Barney Gómez',
    birthday: '1947-05-01',
    currentJob: 'Actor de doblaje',
  );

  await insertPerson(jessicaAngeles);
  await insertPerson(pepeLavastida);
  await insertPerson(claudiaMotta);
  await insertPerson(gerardoReyero);
  await insertPerson(rossyAguirre);
  await insertPerson(luisLeonardoCarreton);

  // A method that retrieves all the dogs from the dogs table.
  Future<List<Person>> people() async {
    // Get a reference to the database.
    final db = await database;

    // Query the table for all the dogs.
    final List<Map<String, Object?>> peopleMaps = await db.query('people');

    // Convert the list of each dog's fields into a list of `Dog` objects.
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

  // Now, use the method above to retrieve all the dogs.
  print(await people()); // Prints a list that include Fido.

  runApp(const MainApp());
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

  // Convierte una instancia de Person en un Map. Las claves deben coincidir
  // con los nombres de las columnas en la base de datos.
  Map<String, Object?> toMap() {
    return {
      'name': name,
      'last_name': lastName,
      'alias': alias,
      'birthday': birthday,
      'current_job': currentJob,
    };
  }

  // Facilita inspeccionar la información de cada Person al imprimirla.
  @override
  String toString() {
    return 'Person{name: $name, lastName: $lastName, alias: $alias, birthday: $birthday, currentJob: $currentJob}';
  }
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(fontFamily: 'Inter'),
      home: Scaffold(
        backgroundColor: Color(0xFFF8F5F3),
        body: SafeArea(
          child: Padding(
            padding: EdgeInsetsGeometry.all(20),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'ENRTRE NOS',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF542E49),
                              letterSpacing: 2,
                            ),
                          ),
                          Text(
                            'Personas',
                            style: TextStyle(fontSize: 43, letterSpacing: -1.7),
                          ),
                          Text(
                            'Tu agenda de vinculos personales',
                            style: TextStyle(
                              fontSize: 13,
                              color: Color(0xFF675D64),
                            ),
                          ),
                        ],
                      ),
                    ),

                    IconButton.filled(
                      onPressed: () {},
                      icon: Icon(Icons.add),
                      style: IconButton.styleFrom(
                        foregroundColor: Color(0xFFFFFDFC),
                        backgroundColor: Color(0xFF542E49),
                        padding: EdgeInsets.all(13),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 15),
                TextField(
                  style: TextStyle(fontSize: 13),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Color(0xFFFFFDFC),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(
                        color: Color(0xFFE7DED9),
                        strokeAlign: BorderSide.strokeAlignInside,
                        width: 1,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(
                        color: Color(0xFF542E49),
                        strokeAlign: BorderSide.strokeAlignInside,
                        width: 1,
                      ),
                    ),
                    hintText: 'Buscar por nombre o apodo',
                    prefixIcon: Icon(Icons.search),
                    contentPadding: EdgeInsetsGeometry.symmetric(
                      horizontal: 13,
                    ),
                  ),
                ),

                const SizedBox(height: 15),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        '6 PERSONAS',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF675D64),
                          letterSpacing: 1.55,
                        ),
                      ),
                    ),

                    // TODO: Cambiarlo para el final porque el estilo de aqui si esta algo complicado.
                    ViewSelector(),
                  ],
                ),

                const SizedBox(height: 15),
                Expanded(child: PeopleGrid()),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

enum ViewMode { grid, list }

class ViewSelector extends StatefulWidget {
  const ViewSelector({super.key});

  @override
  State<ViewSelector> createState() => _ViewSelectorState();
}

class _ViewSelectorState extends State<ViewSelector> {
  ViewMode selectedView = .grid;

  @override
  Widget build(BuildContext context) {
    return SegmentedButton<ViewMode>(
      showSelectedIcon: false,
      selected: <ViewMode>{selectedView},
      onSelectionChanged: (selection) {
        setState(() => selectedView = selection.first);
      },
      segments: const [
        ButtonSegment(
          value: ViewMode.grid,
          icon: Icon(Icons.grid_view_rounded),
        ),
        ButtonSegment(
          value: ViewMode.list,
          icon: Icon(Icons.format_list_bulleted_rounded),
        ),
      ],
    );
  }
}

class PeopleGrid extends StatefulWidget {
  const PeopleGrid({super.key});

  @override
  State<PeopleGrid> createState() => _PeopleGridState();
}

class _PeopleGridState extends State<PeopleGrid> {
  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      mainAxisExtent: 171,
      children: List.generate(10, (index) {
        return PersonGridCard();
      }),
    );
  }
}

class PersonGridCard extends StatelessWidget {
  const PersonGridCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsGeometry.symmetric(horizontal: 13, vertical: 12),
      decoration: BoxDecoration(
        border: Border.all(
          color: Color(0xFFE7DED9),
          strokeAlign: BorderSide.strokeAlignInside,
          width: 1,
        ),
        borderRadius: BorderRadius.circular(19),
        color: Color(0xFFFFFDFC),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 5,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.asset(
                  'assets/images/monkey.jpg',
                  height: 61,
                  fit: BoxFit.cover,
                ),
              ),

              Spacer(),

              IconButton.filled(
                onPressed: () {
                  print('Algo ha de hacer');
                },
                icon: Icon(Icons.arrow_forward_ios_rounded),
                iconSize: 10,
                style: IconButton.styleFrom(
                  foregroundColor: Color(0xFF542E49),
                  backgroundColor: Color(0xFFF6EEF3),
                  padding: EdgeInsets.all(9),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ],
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Jessica Angeles',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  color: Color(0xFF251E23),
                ),
              ),
              Text(
                '"Zelda"',
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                  color: Color(0xFF542E49),
                ),
              ),

              Text(
                'Actriz de Doblaje',
                style: TextStyle(fontSize: 12, color: Color(0xFF675D64)),
              ),
            ],
          ),

          Text(
            '33 años · 25 abr',
            style: TextStyle(fontSize: 12, color: Color(0xFF675D64)),
          ),
        ],
      ),
    );
  }
}
