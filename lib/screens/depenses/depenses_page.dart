import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../models/depense_model.dart';
import '../../../app/app_routes.dart';
import '../../../utils/app_colors.dart';

class DepensePage extends StatefulWidget {
  const DepensePage({super.key});

  @override
  State<DepensePage> createState() => _DepensePageState();
}

class _DepensePageState extends State<DepensePage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController montantController = TextEditingController();
  final TextEditingController quantiteController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  String categorieDepense = 'Aliment';
  String unite = 'Sac';
  String moyenPaiement = 'Cash';

  @override
  void dispose() {
    montantController.dispose();
    quantiteController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  void _enregistrerDepense() {
    if (_formKey.currentState!.validate()) {
      _showSuccessDialog();
    }
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          contentPadding: const EdgeInsets.fromLTRB(24, 30, 24, 20),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 85,
                height: 85,
                decoration: BoxDecoration(
                  color: Colors.green.shade600,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check, color: Colors.white, size: 50),
              ),
              const SizedBox(height: 20),
              const Text(
                'Dépense enregistrée',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'Votre dépense a été enregistrée avec succès.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 15, color: Colors.black54),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop();

                    // Retour vers le dashboard
                    context.go(AppRoutes.dashboard);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green.shade700,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    'OK',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  String? _validateNumber(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Champ obligatoire';
    }

    final number = num.tryParse(value);
    if (number == null) {
      return 'Entrez un nombre valide';
    }

    if (number <= 0) {
      return 'La valeur doit être supérieure à 0';
    }

    return null;
  }

  String? _validateDescription(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Veuillez ajouter une description';
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgColor,
      appBar: AppBar(
        backgroundColor: BarColeColor,
        elevation: 0,
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: const Column(
          children: [
            Text(
              'Dépenses',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 2),
            Text(
              'Poulailler A',
              style: TextStyle(color: Colors.white70, fontSize: 14),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                _buildHeader(),

                const SizedBox(height: 24),

                _buildSectionTitle('Informations de la dépense'),

                _buildDropdownField(
                  label: 'Catégorie',
                  value: categorieDepense,
                  items: const [
                    'Aliment',
                    'Eau',
                    'Copeaux / litière',
                    'Produit vétérinaire',
                    'Vétérinaire',
                    'Transport',
                    'Matériel',
                    'Réparation',
                    'Main-d’œuvre',
                    'Autre',
                  ],
                  onChanged: (value) {
                    setState(() {
                      categorieDepense = value!;
                    });
                  },
                ),

                _buildInputField(
                  label: 'Montant',
                  controller: montantController,
                  suffix: 'CDF',
                ),

                _buildInputField(
                  label: 'Quantité',
                  controller: quantiteController,
                  suffix: '',
                ),

                _buildDropdownField(
                  label: 'Unité',
                  value: unite,
                  items: const [
                    'Sac',
                    'Kg',
                    'Litre',
                    'Pièce',
                    'Visite',
                    'Course',
                    'Boîte',
                    'Autre',
                  ],
                  onChanged: (value) {
                    setState(() {
                      unite = value!;
                    });
                  },
                ),

                _buildDropdownField(
                  label: 'Paiement',
                  value: moyenPaiement,
                  items: const [
                    'Cash',
                    'Mobile Money',
                    'Banque',
                    'Crédit',
                    'Autre',
                  ],
                  onChanged: (value) {
                    setState(() {
                      moyenPaiement = value!;
                    });
                  },
                ),

                const SizedBox(height: 10),

                _buildDescriptionField(),

                const SizedBox(height: 26),

                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton.icon(
                    onPressed: _enregistrerDepense,
                    icon: const Icon(Icons.save, color: Colors.white),
                    label: const Text(
                      'Enregistrer la dépense',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ButtonBg,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.amber.shade50,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.amber.shade100),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: ButtonBg,
            child: const Icon(Icons.payments, color: Colors.white, size: 30),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Nouvelle dépense',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text(
                  'Enregistrez les sorties d’argent de votre élevage.',
                  style: TextStyle(fontSize: 14, color: Colors.black54),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 14),
        child: Text(
          title,
          style: TextStyle(
            color: BarColeColor,
            fontSize: 19,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildInputField({
    required String label,
    required TextEditingController controller,
    required String suffix,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          Expanded(
            flex: 4,
            child: Text(
              label,
              style: const TextStyle(fontSize: 16, color: Colors.black87),
            ),
          ),
          Expanded(
            flex: 5,
            child: TextFormField(
              controller: controller,
              validator: _validateNumber,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                suffixText: suffix.isEmpty ? null : suffix,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: BarColeColor, width: 1.5),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdownField({
    required String label,
    required String value,
    required List<String> items,
    required void Function(String?) onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          Expanded(
            flex: 4,
            child: Text(
              label,
              style: const TextStyle(fontSize: 16, color: Colors.black87),
            ),
          ),
          Expanded(
            flex: 5,
            child: DropdownButtonFormField<String>(
              value: value,
              items: items.map((item) {
                return DropdownMenuItem(value: item, child: Text(item));
              }).toList(),
              onChanged: onChanged,
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: Colors.amber.shade700,
                    width: 1.5,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDescriptionField() {
    return TextFormField(
      controller: descriptionController,
      validator: _validateDescription,
      maxLines: 4,
      decoration: InputDecoration(
        labelText: 'Description',
        hintText: 'Ex : achat aliment ponte, transport, vétérinaire...',
        alignLabelWithHint: true,
        contentPadding: const EdgeInsets.all(14),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.amber.shade700, width: 1.5),
        ),
      ),
    );
  }
}
