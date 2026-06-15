class CollecteModel {
  final String id;
  final DateTime date;
  final String poulailler;

  final int oeufsCollectes;
  final int oeufsCasses;
  final int oeufsSales;

  final double quantiteAliment;
  final String typeAliment;

  final double quantiteEau;
  final int mortalite;

  final String observation;

  CollecteModel({
    required this.id,
    required this.date,
    required this.poulailler,
    required this.oeufsCollectes,
    required this.oeufsCasses,
    required this.oeufsSales,
    required this.quantiteAliment,
    required this.typeAliment,
    required this.quantiteEau,
    required this.mortalite,
    required this.observation,
  });

  int get oeufsVendables {
    return oeufsCollectes - oeufsCasses - oeufsSales;
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'date': date.toIso8601String(),
      'poulailler': poulailler,
      'oeufsCollectes': oeufsCollectes,
      'oeufsCasses': oeufsCasses,
      'oeufsSales': oeufsSales,
      'oeufsVendables': oeufsVendables,
      'quantiteAliment': quantiteAliment,
      'typeAliment': typeAliment,
      'quantiteEau': quantiteEau,
      'mortalite': mortalite,
      'observation': observation,
    };
  }

  factory CollecteModel.fromMap(Map<String, dynamic> map) {
    return CollecteModel(
      id: map['id'],
      date: DateTime.parse(map['date']),
      poulailler: map['poulailler'],
      oeufsCollectes: map['oeufsCollectes'],
      oeufsCasses: map['oeufsCasses'],
      oeufsSales: map['oeufsSales'],
      quantiteAliment: map['quantiteAliment'],
      typeAliment: map['typeAliment'],
      quantiteEau: map['quantiteEau'],
      mortalite: map['mortalite'],
      observation: map['observation'],
    );
  }
}
