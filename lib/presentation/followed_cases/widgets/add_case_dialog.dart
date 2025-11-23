import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_bottom_bar.dart';

/// Dialog for adding new case to follow
class AddCaseDialog extends StatefulWidget {
  final Function(Map<String, dynamic>) onAddCase;

  const AddCaseDialog({
    super.key,
    required this.onAddCase,
  });

  @override
  State<AddCaseDialog> createState() => _AddCaseDialogState();
}

class _AddCaseDialogState extends State<AddCaseDialog> {
  final _formKey = GlobalKey<FormState>();
  final _caseNameController = TextEditingController();
  final _courtController = TextEditingController();
  final _caseNumberController = TextEditingController();
  String _selectedStatus = 'Active';
  DateTime? _nextHearingDate;

  @override
  void dispose() {
    _caseNameController.dispose();
    _courtController.dispose();
    _caseNumberController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 7)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) {
      setState(() {
        _nextHearingDate = picked;
      });
    }
  }

  void _submitForm() {
    if (_formKey.currentState?.validate() ?? false) {
      final newCase = {
        'id': DateTime.now().millisecondsSinceEpoch,
        'caseName': _caseNameController.text,
        'court': _courtController.text,
        'caseNumber': _caseNumberController.text,
        'status': _selectedStatus,
        'nextHearing': _nextHearingDate != null
            ? '${_nextHearingDate!.day}/${_nextHearingDate!.month}/${_nextHearingDate!.year}'
            : 'Not scheduled',
        'progress': 0,
        'addedDate': DateTime.now(),
      };
      widget.onAddCase(newCase);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(3.w),
      ),
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(5.w),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CustomIconWidget(
                      iconName: 'add_circle',
                      size: 24,
                      color: colorScheme.primary,
                    ),
                    SizedBox(width: 2.w),
                    Expanded(
                      child: Text(
                        'Track New Case',
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
                SizedBox(height: 2.h),
                TextFormField(
                  controller: _caseNameController,
                  decoration: const InputDecoration(
                    labelText: 'Case Name',
                    hintText: 'Enter case name',
                    prefixIcon: Icon(Icons.gavel),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter case name';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 2.h),
                TextFormField(
                  controller: _caseNumberController,
                  decoration: const InputDecoration(
                    labelText: 'Case Number',
                    hintText: 'Enter case number',
                    prefixIcon: Icon(Icons.numbers),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter case number';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 2.h),
                TextFormField(
                  controller: _courtController,
                  decoration: const InputDecoration(
                    labelText: 'Court',
                    hintText: 'Enter court name',
                    prefixIcon: Icon(Icons.account_balance),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter court name';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 2.h),
                DropdownButtonFormField<String>(
                  value: _selectedStatus,
                  decoration: const InputDecoration(
                    labelText: 'Status',
                    prefixIcon: Icon(Icons.info),
                  ),
                  items: ['Active', 'Pending', 'Urgent']
                      .map((status) => DropdownMenuItem(
                            value: status,
                            child: Text(status),
                          ))
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        _selectedStatus = value;
                      });
                    }
                  },
                ),
                SizedBox(height: 2.h),
                InkWell(
                  onTap: () => _selectDate(context),
                  child: InputDecorator(
                    decoration: const InputDecoration(
                      labelText: 'Next Hearing Date',
                      prefixIcon: Icon(Icons.calendar_today),
                      suffixIcon: Icon(Icons.arrow_drop_down),
                    ),
                    child: Text(
                      _nextHearingDate != null
                          ? '${_nextHearingDate!.day}/${_nextHearingDate!.month}/${_nextHearingDate!.year}'
                          : 'Select date',
                      style: theme.textTheme.bodyMedium,
                    ),
                  ),
                ),
                SizedBox(height: 3.h),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Cancel'),
                      ),
                    ),
                    SizedBox(width: 3.w),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: _submitForm,
                        child: const Text('Add Case'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
