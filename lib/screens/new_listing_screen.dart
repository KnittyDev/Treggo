import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

/// Yeni ilan (Sell) sayfası: fotoğraf, başlık, fiyat (€), kategori, durum, açıklama, konum.
class NewListingScreen extends StatefulWidget {
  const NewListingScreen({super.key});

  @override
  State<NewListingScreen> createState() => _NewListingScreenState();
}

class _NewListingScreenState extends State<NewListingScreen> {
  final _titleController = TextEditingController();
  final _priceController = TextEditingController(text: '0.00');
  final _descriptionController = TextEditingController();
  final _locationController = TextEditingController(text: 'Pristina, Kosovo');

  String? _selectedCategory;
  String _condition = 'New';
  static const List<String> _conditions = ['New', 'Used - Good', 'Used - Fair'];

  static const List<String> _categories = [
    'Cars', 'Tech', 'Furniture', 'Home', 'Fashion',
    'Electronics', 'Sports', 'Books', 'Toys', 'Garden',
    'Tools', 'Appliances', 'Music', 'Baby', 'Other',
  ];

  @override
  void dispose() {
    _titleController.dispose();
    _priceController.dispose();
    _descriptionController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.pureWhite,
      appBar: AppBar(
        backgroundColor: AppTheme.pureWhite,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: AppTheme.pureBlack),
          onPressed: () => Navigator.of(context).pop(),
        ),
        centerTitle: true,
        title: Text(
          'New Listing',
          style: GoogleFonts.inter(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: AppTheme.pureBlack,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildPhotoUpload(),
            const SizedBox(height: 24),
            _buildLabel('Title'),
            const SizedBox(height: 8),
            _buildTextField(
              controller: _titleController,
              hint: 'What are you selling?',
            ),
            const SizedBox(height: 20),
            _buildLabel('Price'),
            const SizedBox(height: 8),
            _buildPriceField(),
            const SizedBox(height: 20),
            _buildLabel('Category'),
            const SizedBox(height: 8),
            _buildCategoryDropdown(),
            const SizedBox(height: 20),
            _buildLabel('Condition'),
            const SizedBox(height: 10),
            _buildConditionChips(),
            const SizedBox(height: 20),
            _buildLabel('Description'),
            const SizedBox(height: 8),
            _buildDescriptionField(),
            const SizedBox(height: 20),
            _buildLabel('Location'),
            const SizedBox(height: 8),
            _buildLocationField(),
            const SizedBox(height: 32),
            _buildPostButton(),
            SizedBox(height: MediaQuery.of(context).padding.bottom + 24),
          ],
        ),
      ),
    );
  }

  Widget _buildPhotoUpload() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GestureDetector(
          onTap: () {},
          child: Container(
            height: 160,
            decoration: BoxDecoration(
              color: AppTheme.lightGray.withValues(alpha: 0.4),
              borderRadius: BorderRadius.circular(12),
            ),
            child: CustomPaint(
              painter: _DashedBorderPainter(),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: const BoxDecoration(
                      color: AppTheme.pureBlack,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.add_photo_alternate_outlined,
                      color: AppTheme.pureWhite,
                      size: 28,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Add Photos',
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.pureBlack,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Tap to upload up to 10 photos',
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      color: AppTheme.grayText,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: List.generate(3, (index) {
            return Container(
              margin: EdgeInsets.only(right: index < 2 ? 12 : 0),
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: AppTheme.lightGray,
                borderRadius: BorderRadius.circular(8),
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: AppTheme.pureBlack,
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      style: GoogleFonts.inter(fontSize: 15, color: AppTheme.pureBlack),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: GoogleFonts.inter(fontSize: 15, color: AppTheme.grayText),
        filled: true,
        fillColor: AppTheme.lightGray,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
    );
  }

  Widget _buildPriceField() {
    return TextField(
      controller: _priceController,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(r'[\d.]')),
      ],
      style: GoogleFonts.inter(fontSize: 15, color: AppTheme.pureBlack),
      decoration: InputDecoration(
        prefixText: '€ ',
        prefixStyle: GoogleFonts.inter(
          fontSize: 15,
          fontWeight: FontWeight.w500,
          color: AppTheme.pureBlack,
        ),
        hintText: '0.00',
        hintStyle: GoogleFonts.inter(fontSize: 15, color: AppTheme.grayText),
        filled: true,
        fillColor: AppTheme.lightGray,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
    );
  }

  Widget _buildCategoryDropdown() {
    return GestureDetector(
      onTap: () => _showCategoryPicker(context),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: AppTheme.lightGray,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                _selectedCategory ?? 'Select Category',
                style: GoogleFonts.inter(
                  fontSize: 15,
                  color: _selectedCategory != null
                      ? AppTheme.pureBlack
                      : AppTheme.grayText,
                ),
              ),
            ),
            const Icon(
              Icons.keyboard_arrow_down,
              color: AppTheme.pureBlack,
              size: 24,
            ),
          ],
        ),
      ),
    );
  }

  void _showCategoryPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.pureWhite,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => SafeArea(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.6,
          ),
          child: ListView(
            shrinkWrap: true,
            children: _categories
                .map((c) => ListTile(
                      title: Text(
                        c,
                        style: GoogleFonts.inter(
                          fontSize: 16,
                          color: AppTheme.pureBlack,
                        ),
                      ),
                      onTap: () {
                        setState(() => _selectedCategory = c);
                        Navigator.pop(context);
                      },
                    ))
                .toList(),
          ),
        ),
      ),
    );
  }

  Widget _buildConditionChips() {
    return Row(
      children: _conditions.map((c) {
        final isSelected = _condition == c;
        return Padding(
          padding: const EdgeInsets.only(right: 10),
          child: GestureDetector(
            onTap: () => setState(() => _condition = c),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: isSelected ? AppTheme.pureBlack : AppTheme.lightGray,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                c,
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: isSelected ? AppTheme.pureWhite : AppTheme.pureBlack,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildDescriptionField() {
    return TextField(
      controller: _descriptionController,
      maxLines: 4,
      style: GoogleFonts.inter(fontSize: 15, color: AppTheme.pureBlack),
      decoration: InputDecoration(
        hintText:
            'Describe the details, brand, condition, and any flaws...',
        hintStyle: GoogleFonts.inter(fontSize: 15, color: AppTheme.grayText),
        filled: true,
        fillColor: AppTheme.lightGray,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.all(16),
        alignLabelWithHint: true,
      ),
    );
  }

  Widget _buildLocationField() {
    return TextField(
      controller: _locationController,
      style: GoogleFonts.inter(fontSize: 15, color: AppTheme.pureBlack),
      decoration: InputDecoration(
        prefixIcon: const Icon(
          Icons.location_on_outlined,
          color: AppTheme.grayText,
          size: 22,
        ),
        hintText: 'Pristina, Kosovo',
        hintStyle: GoogleFonts.inter(fontSize: 15, color: AppTheme.grayText),
        filled: true,
        fillColor: AppTheme.lightGray,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
    );
  }

  Widget _buildPostButton() {
    return SizedBox(
      height: 52,
      child: ElevatedButton(
        onPressed: () {
          Navigator.of(context).pop();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text('Listing posted'),
              behavior: SnackBarBehavior.floating,
              backgroundColor: AppTheme.pureBlack,
            ),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppTheme.pureBlack,
          foregroundColor: AppTheme.pureWhite,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          'Post Listing',
          style: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

/// Kesikli çerçeve (dashed border) çizer.
class _DashedBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppTheme.grayText.withValues(alpha: 0.35)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;
    const dashWidth = 8.0;
    const dashSpace = 6.0;
    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(1, 1, size.width - 2, size.height - 2),
          const Radius.circular(10),
        ),
      );
    _drawDashedPath(canvas, path, paint, dashWidth, dashSpace);
  }

  void _drawDashedPath(
    Canvas canvas,
    Path path,
    Paint paint,
    double dashWidth,
    double dashSpace,
  ) {
    final pathMetrics = path.computeMetrics();
    for (final metric in pathMetrics) {
      var distance = 0.0;
      while (distance < metric.length) {
        final segment = metric.extractPath(
          distance,
          distance + dashWidth,
        );
        canvas.drawPath(segment, paint);
        distance += dashWidth + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
