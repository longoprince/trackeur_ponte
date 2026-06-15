class DepenseModel {
  final String id;
  final String categorie;
  final double montant;
  final double quantite;
  final String unite;
  final String moyenPaiement;
  final String description;
  final DateTime date;

  const DepenseModel({
    required this.id,
    required this.categorie,
    required this.montant,
    required this.quantite,
    required this.unite,
    required this.moyenPaiement,
    required this.description,
    required this.date,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'categorie': categorie,
      'montant': montant,
      'quantite': quantite,
      'unite': unite,
      'moyenPaiement': moyenPaiement,
      'description': description,
      'date': date.toIso8601String(),
    };
  }

  factory DepenseModel.fromMap(Map<String, dynamic> map) {
    return DepenseModel(
      id: map['id'],
      categorie: map['categorie'],
      montant: (map['montant'] as num).toDouble(),
      quantite: (map['quantite'] as num).toDouble(),
      unite: map['unite'],
      moyenPaiement: map['moyenPaiement'],
      description: map['description'],
      date: DateTime.parse(map['date']),
    );
  }
}
