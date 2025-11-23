import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:record/record.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_bottom_bar.dart';

/// Message input widget with text field, voice input, and file attachment
class MessageInputWidget extends StatefulWidget {
  final TextEditingController controller;
  final VoidCallback onSend;
  final Function(String)? onVoiceInput;
  final Function(PlatformFile)? onFileAttached;

  const MessageInputWidget({
    super.key,
    required this.controller,
    required this.onSend,
    this.onVoiceInput,
    this.onFileAttached,
  });

  @override
  State<MessageInputWidget> createState() => _MessageInputWidgetState();
}

class _MessageInputWidgetState extends State<MessageInputWidget> {
  bool _isRecording = false;
  final AudioRecorder _audioRecorder = AudioRecorder();
  String? _recordingPath;

  @override
  void dispose() {
    _audioRecorder.dispose();
    super.dispose();
  }

  Future<void> _toggleRecording() async {
    if (_isRecording) {
      await _stopRecording();
    } else {
      await _startRecording();
    }
  }

  Future<void> _startRecording() async {
    try {
      if (await _audioRecorder.hasPermission()) {
        await _audioRecorder.start(const RecordConfig(), path: 'recording.m4a');
        setState(() => _isRecording = true);
        HapticFeedback.mediumImpact();
      } else {
        final status = await Permission.microphone.request();
        if (status.isGranted) {
          await _startRecording();
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to start recording')),
        );
      }
    }
  }

  Future<void> _stopRecording() async {
    try {
      final path = await _audioRecorder.stop();
      setState(() {
        _isRecording = false;
        _recordingPath = path;
      });
      HapticFeedback.lightImpact();

      if (path != null && widget.onVoiceInput != null) {
        widget.onVoiceInput!('Voice message recorded');
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to stop recording')),
        );
      }
    }
  }

  Future<void> _pickFile() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'doc', 'docx', 'txt'],
      );

      if (result != null && result.files.isNotEmpty) {
        HapticFeedback.lightImpact();
        if (widget.onFileAttached != null) {
          widget.onFileAttached!(result.files.first);
        }
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
                content: Text('File attached: ${result.files.first.name}')),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to pick file')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.08),
            blurRadius: 8,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            IconButton(
              icon: CustomIconWidget(
                iconName: 'attach_file',
                color: colorScheme.primary,
                size: 24,
              ),
              onPressed: _pickFile,
              tooltip: 'Attach document',
            ),
            Expanded(
              child: Container(
                constraints: BoxConstraints(minHeight: 6.h, maxHeight: 15.h),
                decoration: BoxDecoration(
                  color: colorScheme.surface,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: colorScheme.outline,
                    width: 1,
                  ),
                ),
                child: TextField(
                  controller: widget.controller,
                  maxLines: null,
                  textInputAction: TextInputAction.newline,
                  style: theme.textTheme.bodyMedium,
                  decoration: InputDecoration(
                    hintText: 'Ask a legal question...',
                    hintStyle: theme.textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurface.withValues(alpha: 0.6),
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 4.w,
                      vertical: 1.5.h,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(width: 2.w),
            IconButton(
              icon: CustomIconWidget(
                iconName: _isRecording ? 'stop' : 'mic',
                color: _isRecording ? colorScheme.error : colorScheme.primary,
                size: 24,
              ),
              onPressed: _toggleRecording,
              tooltip: _isRecording ? 'Stop recording' : 'Voice input',
            ),
            IconButton(
              icon: CustomIconWidget(
                iconName: 'send',
                color: widget.controller.text.isEmpty
                    ? colorScheme.onSurface.withValues(alpha: 0.4)
                    : colorScheme.primary,
                size: 24,
              ),
              onPressed: widget.controller.text.isEmpty
                  ? null
                  : () {
                      HapticFeedback.lightImpact();
                      widget.onSend();
                    },
              tooltip: 'Send message',
            ),
          ],
        ),
      ),
    );
  }
}
