import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: FiltersScreen());
  }
}

class FiltersScreen extends StatefulWidget {
  const FiltersScreen({super.key});

  @override
  State<FiltersScreen> createState() => _FiltersScreenState();
}

class _FiltersScreenState extends State<FiltersScreen> {
  final List<String> _categories = [
    'Eggs',
    'Noodles & Pasta',
    'chips & Crisps',
    'Fast Food',
  ];

  final List<String> _brands = [
    'Individual Callection',
    'Cocola',
    'Ifad',
    'Kazi Farmas',
  ];

  final Set<String> _selectedCategories = {'Eggs'};
  final Set<String> _selectedBrands = {"Cocola"};

  static const Color _activeGreen = Color(0xFF53B175);
  static const Color _borderGray = Color(0xFFB1B1B1);
  static const Color _textDark = Color(0xFF181725);
  static const Color _panelBg = Color(0xFFF2F3F2);

  void _toggleItem(Set<String> set, String item) {
    setState(() {
      if (set.contains(item)) {
        set.remove(item);
      } else {
        set.add(item);
      }
    });
  }

  Widget _buildCheckboxItem(String title, bool isSelected, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsetsGeometry.only(bottom: 16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Row(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: isSelected ? _activeGreen : Colors.transparent,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: isSelected ? _activeGreen : _borderGray,
                  width: 1.5,
                ),
              ),
              child: isSelected
                  ? const Icon(Icons.check, size: 16, color: Colors.white)
                  : null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: isSelected ? FontWeight.w500 : FontWeight.w400,
                  color: isSelected ? _activeGreen : _textDark,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.maybePop(context),
                    child: Icon(Icons.close, size: 22, color: _textDark),
                  ),
                  Expanded(
                    child: Center(
                      child: Text(
                        "Filters",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight(400),
                          color: _textDark,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 22),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(25, 28, 25, 16),
                decoration: const BoxDecoration(
                  color: _panelBg,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Categories",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight(600),
                          color: _textDark,
                        ),
                      ),
                      const SizedBox(height: 18),
                      ..._categories.map(
                        (Category) => _buildCheckboxItem(
                          Category,
                          _selectedCategories.contains(Category),
                          () => _toggleItem(_selectedCategories, Category),
                        ),
                      ),
                      const SizedBox(height: 14),
                      const Text(
                        "Brand",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight(600),
                          color: _textDark,
                        ),
                      ),
                      const SizedBox(height: 18),
                      ..._brands.map(
                        (brand) => _buildCheckboxItem(
                          brand,
                          _selectedBrands.contains(brand),
                          () => _toggleItem(_selectedBrands, brand),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Container(
              color: _panelBg,
              padding: EdgeInsets.fromLTRB(25, 10, 25, 20),
              child: SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _activeGreen,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(19),
                    ),
                    elevation: 0,
                  ),
                  onPressed: () {
                    Navigator.maybePop(context, {
                      'categories': _selectedCategories.toList(),
                      'brands': _selectedBrands.toList(),
                    });

                  },
                  child: const Text("Apply Filter",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight(600)
                  ),),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
