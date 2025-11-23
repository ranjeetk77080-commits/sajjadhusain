import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_theme.dart';

class WorkspaceFabWidget extends StatelessWidget {
  final int selectedTabIndex;
  final VoidCallback onPressed;

  const WorkspaceFabWidget({
    super.key,
    required this.selectedTabIndex,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final fabData = _getFabData();

    return FloatingActionButton.extended(
      onPressed: onPressed,
      backgroundColor: AppTheme.primary,
      foregroundColor: Colors.white,
      elevation: 4.0,
      icon: Icon(fabData['icon'], size: 20),
      label: Text(
        fabData['label'],
        style: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.1,
        ),
      ),
    );
  }

  Map<String, dynamic> _getFabData() {
    switch (selectedTabIndex) {
      case 0:
        return {'icon': Icons.bookmark_add, 'label': 'Add Bookmark'};
      case 1:
        return {'icon': Icons.note_add, 'label': 'Add Note'};
      case 2:
        return {'icon': Icons.create_new_folder, 'label': 'New Collection'};
      default:
        return {'icon': Icons.add, 'label': 'Add Item'};
    }
  }
}
