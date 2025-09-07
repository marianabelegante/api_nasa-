import 'package:flutter/material.dart';
import '../controller/neo_controller.dart';
import '../model/neo_item.dart';
import 'lookup_details_page.dart';

class LookupTab extends StatefulWidget {
  const LookupTab({super.key});

  @override
  State<LookupTab> createState() => _LookupTabState();
}

class _LookupTabState extends State<LookupTab> {
  final TextEditingController _idController = TextEditingController();
  final NeoController _controller = NeoController();

  Future<NEOItem>? _futureItem;

  void _lookup() {
    final id = _idController.text.trim();
    if (id.isEmpty) return;
    setState(() {
      _futureItem = _controller.getAsteroidById(id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _idController,
                  decoration: const InputDecoration(
                    labelText: "Digite o ID do asteroide",
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.search),
                onPressed: _lookup,
              )
            ],
          ),
        ),
        Expanded(
          child: _futureItem == null
              ? const Center(child: Text("Digite um ID e pesquise"))
              : FutureBuilder<NEOItem>(
                  future: _futureItem,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState ==
                        ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (snapshot.hasError) {
                      return Center(child: Text("Erro: ${snapshot.error}"));
                    }
                    if (!snapshot.hasData) {
                      return const Center(child: Text("Nenhum resultado"));
                    }
                    final item = snapshot.data!;
                    return LookupDetailsPage(item: item);
                  },
                ),
        ),
      ],
    );
  }
}
