import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:app/database.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  initializeDateFormatting('es_MX');

  final jessicaAngeles = Person(
    name: 'Jessica',
    lastName: 'Angeles',
    alias: 'Zelda',
    birthday: '1993-04-23',
    currentJob: 'Actriz de doblaje',
  );
  final luisLeonardoCarreton = Person(
    name: 'Luis Leonardo',
    lastName: 'Carretón',
    alias: 'Spider-Man (PS4)',
    birthday: '1985-08-29',
    currentJob: 'Actor de doblaje',
  );

  final rossyAguirre = Person(
    name: 'Rossy',
    lastName: 'Aguirre',
    alias: 'Akane Tendo',
    birthday: '1970-12-19',
    currentJob: 'Actriz de doblaje',
  );

  final gerardoReyero = Person(
    name: 'Gerardo',
    lastName: 'Reyero',
    alias: 'Homero Simpson',
    birthday: '1965-02-23',
    currentJob: 'Actor de doblaje',
  );

  final claudiaMotta = Person(
    name: 'Claudia',
    lastName: 'Motta',
    alias: 'Bart Simpson',
    birthday: '1977-04-06',
    currentJob: 'Actriz de doblaje',
  );

  final pepeLavastida = Person(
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

  runApp(const MainApp());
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
  List<Person> _people = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final data = await getPeople();
    if (!mounted) return;
    setState(() {
      _people = data;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }

    return GridView.builder(
      itemCount: _people.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        mainAxisExtent: 171,
      ),
      itemBuilder: (context, index) {
        final person = _people[index];
        return PersonGridCard(person: person);
      },
    );
  }
}

class PersonGridCard extends StatelessWidget {
  final Person person;

  const PersonGridCard({super.key, required this.person});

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
                '${person.name} ${person.lastName}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  color: Color(0xFF251E23),
                ),
              ),
              Text(
                '"${person.alias}"',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                  color: Color(0xFF542E49),
                ),
              ),

              Text(
                person.currentJob,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 12, color: Color(0xFF675D64)),
              ),
            ],
          ),

          Text(
            formatBirthday(person.birthday),
            style: TextStyle(fontSize: 12, color: Color(0xFF675D64)),
          ),
        ],
      ),
    );
  }
}

String formatBirthday(String birthday) {
  final date = DateTime.parse(birthday).toLocal();
  final yearsOld = DateTime.now().year - date.year;

  final formatDate = DateFormat('dd-MMM', 'es_MX').format(date);

  return "$yearsOld años • $formatDate";
}
