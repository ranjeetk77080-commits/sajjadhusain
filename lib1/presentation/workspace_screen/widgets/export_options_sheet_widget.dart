import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_theme.dart';

class ExportOptionsSheetWidget extends StatefulWidget {
  final int selectedCount;
  final VoidCallback onExportComplete;

  const ExportOptionsSheetWidget({
    super.key,
    required this.selectedCount,
    required this.onExportComplete,
  });

  @override
  State<ExportOptionsSheetWidget> createState() =>
      _ExportOptionsSheetWidgetState();
}

class _ExportOptionsSheetWidgetState extends State<ExportOptionsSheetWidget> {
  String _selectedFormat = 'pdf';
  bool _includeAnnotations = true;
  bool _includeCitations = true;
  bool _includeMetadata = false;
  bool _isExporting = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      height: MediaQuery.of(context).size.height * 0.7,
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          // Handle bar
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: theme.colorScheme.onSurfaceVariant.withAlpha(77),
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: theme.colorScheme.outline.withAlpha(51),
                ),
              ),
            ),
            child: Row(
              children: [
                Text(
                  'Export ${widget.selectedCount} Items',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(
                    Icons.close,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),

          // Export options
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Export format
                  Text(
                    'Export Format',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildFormatOptions(theme),

                  const SizedBox(height: 24),

                  // Export options
                  Text(
                    'Include Options',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildIncludeOptions(theme),

                  const SizedBox(height: 32),

                  // Preview info
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppTheme.primary.withAlpha(13),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppTheme.primary.withAlpha(51)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.info_outline,
                              size: 20,
                              color: AppTheme.primary,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Export Preview',
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: AppTheme.primary,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Your export will include ${widget.selectedCount} items in ${_selectedFormat.toUpperCase()} format${_includeAnnotations ? ' with annotations' : ''}${_includeCitations ? ' and citations' : ''}.',
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            color: theme.colorScheme.onSurface,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Action button
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(color: theme.colorScheme.outline.withAlpha(51)),
              ),
            ),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _isExporting ? null : _startExport,
                icon:
                    _isExporting
                        ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Colors.white,
                            ),
                          ),
                        )
                        : const Icon(Icons.download),
                label: Text(
                  _isExporting ? 'Exporting...' : 'Start Export',
                  style: const TextStyle(color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primary,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFormatOptions(ThemeData theme) {
    final formats = [
      {
        'value': 'pdf',
        'label': 'PDF Report',
        'description': 'Professional document with formatting',
        'icon': Icons.picture_as_pdf,
      },
      {
        'value': 'docx',
        'label': 'Word Document',
        'description': 'Editable document format',
        'icon': Icons.description,
      },
      {
        'value': 'csv',
        'label': 'CSV Spreadsheet',
        'description': 'Data table format for analysis',
        'icon': Icons.table_chart,
      },
    ];

    return Column(
      children:
          formats.map((format) {
            return Container(
              margin: const EdgeInsets.only(bottom: 8),
              child: InkWell(
                onTap: () {
                  setState(() {
                    _selectedFormat = format['value'] as String;
                  });
                },
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color:
                        _selectedFormat == format['value']
                            ? AppTheme.primary.withAlpha(26)
                            : theme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color:
                          _selectedFormat == format['value']
                              ? AppTheme.primary
                              : theme.colorScheme.outline.withAlpha(77),
                      width: _selectedFormat == format['value'] ? 2 : 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        format['icon'] as IconData,
                        color:
                            _selectedFormat == format['value']
                                ? AppTheme.primary
                                : theme.colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              format['label'] as String,
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w600,
                                color:
                                    _selectedFormat == format['value']
                                        ? AppTheme.primary
                                        : theme.colorScheme.onSurface,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              format['description'] as String,
                              style: GoogleFonts.inter(
                                fontSize: 12,
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (_selectedFormat == format['value'])
                        Icon(
                          Icons.check_circle,
                          color: AppTheme.primary,
                          size: 20,
                        ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
    );
  }

  Widget _buildIncludeOptions(ThemeData theme) {
    return Column(
      children: [
        SwitchListTile(
          title: const Text('Include Annotations'),
          subtitle: const Text('Add your notes and highlights'),
          value: _includeAnnotations,
          onChanged: (value) {
            setState(() {
              _includeAnnotations = value;
            });
          },
          contentPadding: EdgeInsets.zero,
        ),
        SwitchListTile(
          title: const Text('Include Citations'),
          subtitle: const Text('Add proper legal citations'),
          value: _includeCitations,
          onChanged: (value) {
            setState(() {
              _includeCitations = value;
            });
          },
          contentPadding: EdgeInsets.zero,
        ),
        SwitchListTile(
          title: const Text('Include Metadata'),
          subtitle: const Text('Add creation dates and tags'),
          value: _includeMetadata,
          onChanged: (value) {
            setState(() {
              _includeMetadata = value;
            });
          },
          contentPadding: EdgeInsets.zero,
        ),
      ],
    );
  }

  void _startExport() async {
    setState(() {
      _isExporting = true;
    });

    // Simulate export process
    await Future.delayed(const Duration(seconds: 3));

    if (mounted) {
      setState(() {
        _isExporting = false;
      });

      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Exported ${widget.selectedCount} items successfully!'),
          backgroundColor: AppTheme.success,
        ),
      );

      Navigator.pop(context);
      widget.onExportComplete();
    }
  }
}
