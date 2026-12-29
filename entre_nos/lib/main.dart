import 'package:material_ui/material_ui.dart';

void main() {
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
                        foregroundColor: Colors.white, // Icon color
                        backgroundColor: Color(0xFF542E49), // Fill color
                        padding: EdgeInsets.all(13),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            15,
                          ), // Default is circular (StadiumBorder)
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 15),
                TextField(
                  style: TextStyle(fontSize: 13),
                  decoration: InputDecoration(
                    fillColor: Colors.white,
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
