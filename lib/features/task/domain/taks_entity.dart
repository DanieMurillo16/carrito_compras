class TaksEntity {
  final int idtaks;
  final String description;
  final bool estado;

  TaksEntity({this.idtaks = 1, required this.description, required this.estado});

  TaksEntity copyWith({int? idtaks, String? description, bool? estado}) =>
      TaksEntity(
        idtaks: idtaks ?? this.idtaks,
        description: description ?? this.description,
        estado: estado ?? this.estado,
      );
}
