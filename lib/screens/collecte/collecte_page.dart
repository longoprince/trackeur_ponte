import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:trackeur_ponte/utils/app_colors.dart';
import 'package:trackeur_ponte/utils/app_assets.dart';
import '../../../app/app_routes.dart';

class CollectePage extends StatefulWidget {
  const CollectePage({super.key});

  @override
  State<CollectePage> createState() => _CollectePageState();
}

class _CollectePageState extends State<CollectePage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController oeufsCollectesController = TextEditingController(
    text: '0',
  );
  final TextEditingController oeufsCassesController = TextEditingController(
    text: '0',
  );
  final TextEditingController oeufsSalesController = TextEditingController(
    text: '0',
  );
  final TextEditingController quantiteAlimentController = TextEditingController(
    text: '0',
  );
  final TextEditingController quantiteEauController = TextEditingController(
    text: '0',
  );
  final TextEditingController mortaliteController = TextEditingController(
    text: '0',
  );
  final TextEditingController observationController = TextEditingController();

  String typeAliment = 'Ponte';

  @override
  void dispose() {
    oeufsCollectesController.dispose();
    oeufsCassesController.dispose();
    oeufsSalesController.dispose();
    quantiteAlimentController.dispose();
    quantiteEauController.dispose();
    mortaliteController.dispose();
    observationController.dispose();
    super.dispose();
  }

  void _enregistrerSuivi() {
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
                'Enregistré',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'Le suivi du jour a été enregistré avec succès.',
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

                    // Remplace AppRoutes.dashboard par le nom exact
                    // de ta route dashboard si elle est différente.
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

    if (number < 0) {
      return 'La valeur ne peut pas être négative';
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
              'Collecte',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 2),
            Text(
              '11 juin 2026',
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

                _buildSectionTitle('1. Collecte'),
                _buildInputField(
                  label: 'Œufs collectés',
                  controller: oeufsCollectesController,
                  suffix: 'œufs',
                ),
                _buildInputField(
                  label: 'Œufs cassés',
                  controller: oeufsCassesController,
                  suffix: 'œufs',
                ),
                _buildInputField(
                  label: 'Œufs sales',
                  controller: oeufsSalesController,
                  suffix: 'œufs',
                ),

                _buildDivider(),

                _buildSectionTitle('2. Alimentation'),
                _buildInputField(
                  label: 'Quantité donnée',
                  controller: quantiteAlimentController,
                  suffix: 'kg',
                ),
                _buildDropdownField(),

                _buildDivider(),

                _buildSectionTitle('3. Eau'),
                _buildInputField(
                  label: 'Quantité d’eau',
                  controller: quantiteEauController,
                  suffix: 'litres',
                ),

                _buildDivider(),

                _buildSectionTitle('4. Mortalité'),
                _buildInputField(
                  label: 'Nombre de sujets morts',
                  controller: mortaliteController,
                  suffix: 'sujets',
                ),

                _buildDivider(),

                _buildSectionTitle('5. Observation'),
                _buildObservationField(),

                const SizedBox(height: 24),

                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton.icon(
                    onPressed: _enregistrerSuivi,
                    icon: const Icon(Icons.save, color: Colors.white),
                    label: const Text(
                      'Enregistrer la collecte',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: BarColeColor,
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
    return Column(
      children: [
        Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.asset(
                AppAssets.welcomeImage,
                width: 110,
                height: 90,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 16),
            const Expanded(
              child: Text(
                'Poulailler A',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        Row(
          children: [
            Expanded(
              child: _buildInfoBox(icon: Icons.pets, text: '95 poules'),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _buildInfoBox(
                icon: Icons.calendar_month,
                text: '28 semaines',
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _buildInfoBox(
                icon: Icons.check_circle,
                text: 'Normal',
                isStatus: true,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildInfoBox({
    required IconData icon,
    required String text,
    bool isStatus = false,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: BarColeColor, size: 18),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              text,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: isStatus ? BarColeColor : Colors.black87,
              ),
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
            flex: 4,
            child: TextFormField(
              controller: controller,
              validator: _validateNumber,
              keyboardType: TextInputType.number,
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
                  borderSide: BorderSide(color: BarColeColor, width: 1.5),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          SizedBox(
            width: 52,
            child: Text(
              suffix,
              style: const TextStyle(fontSize: 14, color: Colors.black54),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdownField() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          const Expanded(
            flex: 4,
            child: Text(
              'Type d’aliment',
              style: TextStyle(fontSize: 16, color: Colors.black87),
            ),
          ),
          Expanded(
            flex: 5,
            child: DropdownButtonFormField<String>(
              value: typeAliment,
              items: const [
                DropdownMenuItem(value: 'Ponte', child: Text('Ponte')),
                DropdownMenuItem(
                  value: 'Croissance',
                  child: Text('Croissance'),
                ),
                DropdownMenuItem(value: 'Démarrage', child: Text('Démarrage')),
                DropdownMenuItem(value: 'Mélange', child: Text('Mélange')),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    typeAliment = value;
                  });
                }
              },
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
                  borderSide: BorderSide(color: BarColeColor, width: 1.5),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildObservationField() {
    return TextFormField(
      controller: observationController,
      maxLines: 4,
      decoration: InputDecoration(
        hintText: 'Écrivez vos observations ici...',
        contentPadding: const EdgeInsets.all(14),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: BarColeColor, width: 1.5),
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 18),
      child: Divider(color: Colors.grey.shade300, thickness: 1),
    );
  }
}
