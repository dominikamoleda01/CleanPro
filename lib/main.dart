import 'package:material_ui/material_ui.dart';

import 'screens/service_detail_screen.dart';
import 'screens/quote_form_screen.dart';
import 'widgets/czysta_pasja_mark.dart';

// --- Kolory marki Czysta Pasja ---
// Zebrane w jednym miejscu, żeby łatwo było je później podmienić.
const Color kBrandDark = Color(0xFF3A0A1C); // głębokie bordo (nagłówek)
const Color kBrandPrimary = Color(0xFF6E2038); // wino (przyciski, ikony)
const Color kBrandAccent = Color(0xFFB03058); // różowy akcent
const Color kBrandTint = Color(0xFFF7E9EE); // jasny odcień tła ikon
const Color kBackground = Color(0xFFF8F5F6); // jasne tło ekranu
const Color kInk = Color(0xFF251B1F); // kolor tekstu
const Color kMuted = Color(0xFF7B6B71); // kolor tekstu pomocniczego

void main() {
  runApp(const CleanProApp());
}

/// Główny widget aplikacji – ustawia motyw i ekran startowy.
class CleanProApp extends StatelessWidget {
  const CleanProApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CleanPro',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: kBrandPrimary),
        scaffoldBackgroundColor: kBackground,
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

/// Ekran główny z dolnym paskiem nawigacji.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  void _onDestinationSelected(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: _selectedIndex == 0
            ? const _HomeContent()
            : _PlaceholderScreen(index: _selectedIndex),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _onDestinationSelected,
        backgroundColor: Colors.white,
        indicatorColor: kBrandTint,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Start',
          ),
          NavigationDestination(
            icon: Icon(Icons.cleaning_services_outlined),
            selectedIcon: Icon(Icons.cleaning_services),
            label: 'Usługi',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_today_outlined),
            selectedIcon: Icon(Icons.calendar_today),
            label: 'Rezerwacje',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}

/// Treść zakładki „Start”: nagłówek, karty usług i przycisk wyceny.
class _HomeContent extends StatelessWidget {
  const _HomeContent();

  void _showMessage(BuildContext context, String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(text)),
    );
  }

  void _openQuoteForm(BuildContext context, {String? serviceName}) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => QuoteFormScreen(initialService: serviceName),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Nasze usługi',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: kInk,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Wybierz, co chcesz dziś odświeżyć',
                  style: TextStyle(fontSize: 14, color: kMuted),
                ),
                const SizedBox(height: 18),
                _ServiceCard(
                  title: 'Pranie dywanów',
                  description: 'Głębokie pranie, usuwanie plam i zapachów',
                  price: 'od 79 zł',
                  icon: Icons.cleaning_services,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const ServiceDetailScreen(
                          title: 'Pranie dywanów',
                          description:
                              'Profesjonalne pranie dywanów, które przywraca świeżość, kolor i komfort. '
                              'Skutecznie usuwamy zabrudzenia, plamy oraz nieprzyjemne zapachy, '
                              'korzystając ze sprawdzonego sprzętu i bezpiecznych środków.',
                          scope: [
                            'Odkurzanie i przygotowanie powierzchni',
                            'Usuwanie plam i zabrudzeń',
                            'Głębokie pranie ekstrakcyjne',
                            'Neutralizacja nieprzyjemnych zapachów',
                            'Odświeżenie włókien dywanu',
                          ],
                          priceLabel: 'od 79 zł',
                          icon: Icons.cleaning_services,
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 12),
                _ServiceCard(
                  title: 'Czyszczenie tapicerki',
                  description: 'Kanapy, fotele i materace jak nowe',
                  price: 'od 99 zł',
                  icon: Icons.weekend,
                  onTap: () =>
                      _showMessage(context, 'Wybrano: Czyszczenie tapicerki'),
                ),
                const SizedBox(height: 12),
                _ServiceCard(
                  title: 'Detailing samochodowy',
                  description: 'Pranie wnętrza, polerowanie i ochrona lakieru',
                  price: 'od 149 zł',
                  icon: Icons.local_car_wash,
                  onTap: () =>
                      _showMessage(context, 'Wybrano: Detailing samochodowy'),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () => _openQuoteForm(context),
                    style: FilledButton.styleFrom(
                      backgroundColor: kBrandPrimary,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    icon: const Icon(Icons.request_quote_outlined),
                    label: const Text(
                      'Uzyskaj wycenę',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                const _TrustRow(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [kBrandDark, kBrandPrimary],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
      ),
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const CzystaPasjaMark(size: 26),
              ),
              const SizedBox(width: 12),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'CleanPro',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    'by Czysta Pasja',
                    style: TextStyle(fontSize: 12, color: Color(0xFFE8C6D2)),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 26),
          const Text(
            'Dzień dobry!',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Czystość która robi wrażenie.',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Usuwamy plamy, zabrudzenia i nieprzyjemne zapachy. Pracujemy na profesjonalnym sprzęcie i bezpiecznych środkach.',
            style: TextStyle(fontSize: 14, color: Color(0xFFF0DCE3), height: 1.45),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: kBrandAccent,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'Profesjonalna czystość z pasją',
              style: TextStyle(fontSize: 12, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}

/// Pojedyncza karta usługi.
class _ServiceCard extends StatelessWidget {
  const _ServiceCard({
    required this.title,
    required this.description,
    required this.price,
    required this.icon,
    required this.onTap,
  });

  final String title;
  final String description;
  final String price;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: kBrandTint,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: kBrandPrimary, size: 26),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: kInk,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: const TextStyle(fontSize: 12, color: kMuted),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      price,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: kBrandAccent,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: kMuted),
            ],
          ),
        ),
      ),
    );
  }
}

/// Krótki pasek z atutami firmy.
class _TrustRow extends StatelessWidget {
  const _TrustRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: const [
        _TrustItem(icon: Icons.local_shipping_outlined, label: 'Dojazd'),
        _TrustItem(icon: Icons.eco_outlined, label: 'Eko środki'),
        _TrustItem(icon: Icons.verified_outlined, label: 'Gwarancja'),
      ],
    );
  }
}

class _TrustItem extends StatelessWidget {
  const _TrustItem({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: kBrandPrimary, size: 22),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 12, color: kMuted)),
      ],
    );
  }
}

/// Prosta zakładka zastępcza dla pozostałych pozycji menu.
class _PlaceholderScreen extends StatelessWidget {
  const _PlaceholderScreen({required this.index});

  final int index;

  static const _titles = ['Start', 'Usługi', 'Rezerwacje', 'Profil'];
  static const _icons = [
    Icons.home_outlined,
    Icons.cleaning_services_outlined,
    Icons.calendar_today_outlined,
    Icons.person_outline,
  ];

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(_icons[index], size: 56, color: kBrandPrimary),
          const SizedBox(height: 12),
          Text(
            _titles[index],
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: kInk,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Ta zakładka zostanie dodana w kolejnym kroku',
            style: TextStyle(fontSize: 14, color: kMuted),
          ),
        ],
      ),
    );
  }
}
