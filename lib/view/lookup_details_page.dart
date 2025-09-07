import 'package:flutter/material.dart';
import '../model/neo_item.dart';

class LookupDetailsPage extends StatelessWidget {
  final NEOItem item;
  const LookupDetailsPage({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Nome: ${item.name}",
                style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text("ID: ${item.id}"),
            Text("Perigoso: ${item.hazardous ? 'Sim' : 'Não'}"),
            Text(
              "Data Aproximação: ${item.closeApproachDate?.toIso8601String() ?? '---'}",
            ),
            if (item.velocityKmS != null)
              Text("Velocidade: ${item.velocityKmS!.toStringAsFixed(2)} km/s"),
            if (item.missDistanceKm != null)
              Text("Distância: ${item.missDistanceKm!.toStringAsFixed(0)} km"),
            if (item.absMagnitudeH != null)
              Text("Magnitude H: ${item.absMagnitudeH}"),
            if (item.estDiameterMinM != null &&
                item.estDiameterMaxM != null)
              Text(
                  "Diâmetro: ${item.estDiameterMinM!.toStringAsFixed(1)} m - ${item.estDiameterMaxM!.toStringAsFixed(1)} m"),
          ],
        ),
      ),
    );
  }
}

