import 'package:flutter/material.dart';
import '../controller/neo_controller.dart';
import '../model/neo_item.dart';

class BrowseTab extends StatefulWidget {
  const BrowseTab({super.key});

  @override
  State<BrowseTab> createState() => _BrowseTabState();
}

class _BrowseTabState extends State<BrowseTab> {
  final NeoController _controller = NeoController();
  int _page = 0;
  final int _size = 10;
  Future<Map<String, dynamic>>? _futureBrowse;

  @override
  void initState() {
    super.initState();
    _load();
  }

  void _load() {
    setState(() {
      _futureBrowse = _controller.getBrowse(_page, _size);
    });
  }

  void _nextPage() {
    setState(() {
      _page++;
      _load();
    });
  }

  void _prevPage() {
    if (_page > 0) {
      setState(() {
        _page--;
        _load();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Map<String, dynamic>>(
      future: _futureBrowse,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text("Erro: ${snapshot.error}"));
        }
        final data = snapshot.data ?? {};
        final neos = (data['near_earth_objects'] as List<dynamic>? ?? [])
            .cast<Map<String, dynamic>>()
            .map((m) => NEOItem.fromLookup(m))
            .toList();

        return Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: neos.length,
                itemBuilder: (context, i) {
                  final n = neos[i];
                  return ListTile(
                    title: Text(n.name),
                    subtitle: Text("ID: ${n.id}"),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ElevatedButton(
                    onPressed: _page > 0 ? _prevPage : null,
                    child: const Text("Anterior"),
                  ),
                  Text("Página $_page"),
                  ElevatedButton(
                    onPressed: _nextPage,
                    child: const Text("Próxima"),
                  ),
                ],
              ),
            )
          ],
        );
      },
    );
  }
}
