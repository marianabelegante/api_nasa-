import 'package:flutter/material.dart';
import '../controller/neo_controller.dart';
import '../model/neo_item.dart';

class FeedTab extends StatefulWidget {
  const FeedTab({super.key});

  @override
  State<FeedTab> createState() => _FeedTabState();
}

class _FeedTabState extends State<FeedTab> {
  final NeoController _controller = NeoController();
  late Future<List<NEOItem>> _futureFeed;

  @override
  void initState() {
    super.initState();
    _futureFeed = _controller.getFeed(DateTime.now());
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<NEOItem>>(
      future: _futureFeed,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text("Erro: ${snapshot.error}"));
        }
        final items = snapshot.data ?? [];
        return ListView.builder(
          itemCount: items.length,
          itemBuilder: (context, i) {
            final n = items[i];
            return ListTile(
              title: Text(n.name),
              subtitle: Text(
                "Data: ${n.closeApproachDate?.toIso8601String() ?? '---'}\n"
                "Perigoso: ${n.hazardous ? 'Sim' : 'Não'}",
              ),
            );
          },
        );
      },
    );
  }
}
