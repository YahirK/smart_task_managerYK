import 'package:flutter/material.dart';
import 'package:smart_task_manager/l10n/l10n.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final SearchController _searchController = SearchController();

  // Lista de ejemplo de tareas
  final List<String> _allTasks = [
    'Comprar leche',
    'Llamar a mamá',
    'Terminar el reporte',
    'Ir al gimnasio',
    'Pagar las cuentas',
  ];

  List<String> _searchResults = [];

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      _handleSearch(_searchController.text);
    });
  }

  @override
  void dispose() {
    _searchController.removeListener(() {
      _handleSearch(_searchController.text);
    });
    _searchController.dispose();
    super.dispose();
  }

  void _handleSearch(String query) {
    setState(() {
      if (query.isEmpty) {
        _searchResults = [];
      } else {
        _searchResults = _allTasks
            .where((task) => task.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.counterAppBarTitle),
        actions: [
          SearchAnchor(
            searchController: _searchController,
            builder: (BuildContext context, SearchController controller) {
              return IconButton(
                icon: const Icon(Icons.search),
                onPressed: _searchController.openView,
              );
            },
            suggestionsBuilder:
                (BuildContext context, SearchController controller) {
                  return _searchResults.map((result) {
                    return ListTile(
                      title: Text(result),
                      onTap: () {
                        _searchController.closeView(result);
                        // Aquí puedes manejar la selección de un resultado
                      },
                    );
                  });
                },
          ),
        ],
      ),
      body: const Center(child: Text('Contenido de la página principal')),
    );
  }
}
