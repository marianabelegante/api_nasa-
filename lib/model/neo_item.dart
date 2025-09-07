class NEOItem {
  final String id;
  final String name;
  final DateTime? closeApproachDate;
  final bool hazardous;
  final double? velocityKmS;
  final double? missDistanceKm;
  final double? absMagnitudeH;
  final double? estDiameterMinM;
  final double? estDiameterMaxM;

  NEOItem({
    required this.id,
    required this.name,
    required this.closeApproachDate,
    required this.hazardous,
    this.velocityKmS,
    this.missDistanceKm,
    this.absMagnitudeH,
    this.estDiameterMinM,
    this.estDiameterMaxM,
  });

  factory NEOItem.fromFeedMap(Map<String, dynamic> m, {String? dateKey}) {
    DateTime? cadDate;
    double? vel, missKm;

    final List cad = (m['close_approach_data'] as List?) ?? [];
    Map<String, dynamic>? chosen;

    if (dateKey != null) {
      chosen = cad.cast<Map<String, dynamic>?>().firstWhere(
        (x) =>
            x?['close_approach_date'] == dateKey &&
            (x?['orbiting_body'] == 'Earth'),
        orElse: () => null,
      );
    }
    chosen ??= cad.cast<Map<String, dynamic>?>().firstWhere(
      (x) => x?['orbiting_body'] == 'Earth',
      orElse: () => null,
    );

    if (chosen != null) {
      final cadDateStr = chosen['close_approach_date'] as String?;
      if (cadDateStr != null) {
        cadDate = DateTime.tryParse(cadDateStr);
      }
      final rv = chosen['relative_velocity'] as Map<String, dynamic>?;
      if (rv != null) {
        vel = double.tryParse('${rv['kilometers_per_second']}');
      }
      final md = chosen['miss_distance'] as Map<String, dynamic>?;
      if (md != null) {
        missKm = double.tryParse('${md['kilometers']}');
      }
    }

    final diam = (m['estimated_diameter'] as Map<String, dynamic>?)?['meters']
        as Map<String, dynamic>?;
    final minM = diam != null ? (diam['estimated_diameter_min'] as num?) : null;
    final maxM = diam != null ? (diam['estimated_diameter_max'] as num?) : null;

    return NEOItem(
      id: '${m['id']}',
      name: '${m['name']}',
      closeApproachDate: cadDate,
      hazardous: (m['is_potentially_hazardous_asteroid'] == true),
      velocityKmS: vel,
      missDistanceKm: missKm,
      absMagnitudeH:
          m['absolute_magnitude_h'] is num ? (m['absolute_magnitude_h'] as num).toDouble() : null,
      estDiameterMinM: minM?.toDouble(),
      estDiameterMaxM: maxM?.toDouble(),
    );
  }

  factory NEOItem.fromLookup(Map<String, dynamic> m) {
    DateTime? cadDate;
    double? vel, missKm;

    final cad = (m['close_approach_data'] as List?) ?? [];
    Map<String, dynamic>? chosen =
        cad.cast<Map<String, dynamic>?>().firstWhere(
              (x) => x?['orbiting_body'] == 'Earth',
              orElse: () => null,
            );
    chosen ??= cad.isNotEmpty ? cad.first as Map<String, dynamic> : null;

    if (chosen != null) {
      final cadDateStr = chosen['close_approach_date'] as String?;
      if (cadDateStr != null) {
        cadDate = DateTime.tryParse(cadDateStr);
      }
      final rv = chosen['relative_velocity'] as Map<String, dynamic>?;
      if (rv != null) {
        vel = double.tryParse('${rv['kilometers_per_second']}');
      }
      final md = chosen['miss_distance'] as Map<String, dynamic>?;
      if (md != null) {
        missKm = double.tryParse('${md['kilometers']}');
      }
    }

    final diam = (m['estimated_diameter'] as Map<String, dynamic>?)?['meters']
        as Map<String, dynamic>?;
    final minM = diam != null ? (diam['estimated_diameter_min'] as num?) : null;
    final maxM = diam != null ? (diam['estimated_diameter_max'] as num?) : null;

    return NEOItem(
      id: '${m['id']}',
      name: '${m['name']}',
      closeApproachDate: cadDate,
      hazardous: (m['is_potentially_hazardous_asteroid'] == true),
      velocityKmS: vel,
      missDistanceKm: missKm,
      absMagnitudeH:
          m['absolute_magnitude_h'] is num ? (m['absolute_magnitude_h'] as num).toDouble() : null,
      estDiameterMinM: minM?.toDouble(),
      estDiameterMaxM: maxM?.toDouble(),
    );
  }
}
