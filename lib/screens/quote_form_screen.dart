import 'package:material_ui/material_ui.dart';

import '../main.dart' show kBrandPrimary, kBrandTint, kInk, kMuted, kBackground, kBrandAccent;

class QuoteFormScreen extends StatefulWidget {
  const QuoteFormScreen({super.key, this.initialService});

  final String? initialService;

  @override
  State<QuoteFormScreen> createState() => _QuoteFormScreenState();
}

class _QuoteFormScreenState extends State<QuoteFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _notesController = TextEditingController();

  String? _selectedService;

  static const List<String> _services = [
    'Pranie dywanów',
    'Czyszczenie tapicerki',
    'Detailing samochodowy',
  ];

  @override
  void initState() {
    super.initState();
    final initial = widget.initialService;
    if (initial != null && _services.contains(initial)) {
      _selectedService = initial;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _submit() {
    final isValid = _formKey.currentState?.validate() ?? false;
    if (!isValid) return;

    FocusScope.of(context).unfocus();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Formularz został sprawdzony. Dane nie są jeszcze wysyłane do serwera.',
        ),
      ),
    );
    Navigator.of(context).pop();
  }

  String? _requiredValidator(String? value, String message) {
    if (value == null || value.trim().isEmpty) return message;
    return null;
  }

  String? _phoneValidator(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) return 'Podaj numer telefonu';
    final digits = trimmed.replaceAll(RegExp(r'[\s\-\+]'), '');
    if (digits.length < 9 || !RegExp(r'^\d+$').hasMatch(digits)) {
      return 'Podaj poprawny numer telefonu';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackground,
      appBar: AppBar(
        title: const Text('Uzyskaj wycenę'),
        backgroundColor: Colors.white,
        foregroundColor: kInk,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: kBrandTint,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.info_outline, color: kBrandAccent),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Wypełnij formularz, a przygotujemy wycenę dopasowaną do Twoich potrzeb. Na tym etapie formularz nie jest wysyłany automatycznie.',
                        style: TextStyle(fontSize: 13, color: kInk, height: 1.4),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Dane kontaktowe',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: kInk,
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _nameController,
                      textCapitalization: TextCapitalization.words,
                      decoration: _inputDecoration(
                        label: 'Imię *',
                        hint: 'Np. Anna',
                        icon: Icons.person_outline,
                      ),
                      validator: (value) =>
                          _requiredValidator(value, 'Podaj imię'),
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _phoneController,
                      keyboardType: TextInputType.phone,
                      decoration: _inputDecoration(
                        label: 'Telefon *',
                        hint: 'Np. 500 600 700',
                        icon: Icons.phone_outlined,
                      ),
                      validator: _phoneValidator,
                    ),
                    const SizedBox(height: 14),
                    DropdownButtonFormField<String>(
                      initialValue: _selectedService,
                      isExpanded: true,
                      decoration: _inputDecoration(
                        label: 'Rodzaj usługi *',
                        hint: 'Wybierz usługę',
                        icon: Icons.cleaning_services_outlined,
                      ),
                      items: _services
                          .map(
                            (service) => DropdownMenuItem<String>(
                              value: service,
                              child: Text(service),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        setState(() {
                          _selectedService = value;
                        });
                      },
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Wybierz rodzaj usługi';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _notesController,
                      maxLines: 4,
                      decoration: _inputDecoration(
                        label: 'Dodatkowe informacje',
                        hint: 'Np. rozmiar dywanu, rodzaj plam, preferowany termin...',
                        icon: Icons.notes_outlined,
                        alignLabelWithHint: true,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _submit,
                  style: FilledButton.styleFrom(
                    backgroundColor: kBrandPrimary,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  icon: const Icon(Icons.send_outlined),
                  label: const Text(
                    'Wyślij zapytanie',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              const Center(
                child: Text(
                  '* pola wymagane',
                  style: TextStyle(fontSize: 12, color: kMuted),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration({
    required String label,
    required String hint,
    required IconData icon,
    bool alignLabelWithHint = false,
  }) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      alignLabelWithHint: alignLabelWithHint,
      prefixIcon: Icon(icon, color: kBrandPrimary),
      filled: true,
      fillColor: const Color(0xFFFCFAFA),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFE6DDE0)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFE6DDE0)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: kBrandPrimary, width: 1.4),
      ),
    );
  }
}
