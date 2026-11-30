import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:naseem/core/extension/common.dart';
import 'package:naseem/core/utils/snackbar_manager.dart';
import 'package:open_filex/open_filex.dart';

import '../controller/cubit/document_cubit.dart';
import 'document_viewer_screen.dart';

class DocumentPicker extends StatefulWidget {
  final String? existingPath;

  const DocumentPicker({super.key, this.existingPath});

  @override
  State<DocumentPicker> createState() => _DocumentPickerState();
}

class _DocumentPickerState extends State<DocumentPicker> {
  bool _showExisting = true;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DocumentCubit, DocumentState>(
      builder: (context, state) {
        final cubit = context.read<DocumentCubit>();

        if (state.selectedFile == null) {
          if (_showExisting &&
              widget.existingPath != null &&
              widget.existingPath!.isNotEmpty) {
            return Container(
              height: 60,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border.all(
                  color: context.secondary.withValues(alpha: 0.5),
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.insert_drive_file_outlined,
                    size: 26,
                    color: context.primary,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      widget.existingPath!.split('/').last,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  IconButton(
                    tooltip: 'View Doc',
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              DocumentViewerScreen(path: widget.existingPath!),
                        ),
                      );
                    },
                    icon: const Icon(Icons.visibility_outlined),
                  ),
                  IconButton(
                    tooltip: 'Remove',
                    onPressed: () {
                      setState(() => _showExisting = false);
                    },
                    icon: const Icon(Icons.delete_outline, color: Colors.red),
                  ),
                ],
              ),
            );
          }

          return InkWell(
            onTap: state.isPicking ? null : cubit.pickFile,
            borderRadius: BorderRadius.circular(12),
            child: DottedBorder(
              options: RoundedRectDottedBorderOptions(
                color: Theme.of(context).dividerColor,
                radius: const Radius.circular(12),
                dashPattern: const [6, 4],
                strokeWidth: 1.2,
              ),
              child: SizedBox(
                height: 150,
                width: double.infinity,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.cloud_upload_outlined,
                      size: 36,
                      color: Theme.of(context).hintColor,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      state.isPicking ? 'Selecting file...' : 'Upload document',
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'PDF, JPG, PNG · Max 15 MB',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        final file = state.selectedFile!;

        return Container(
          height: 60,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            border: Border.all(color: context.secondary.withValues(alpha: 0.5)),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              Icon(
                Icons.insert_drive_file_outlined,
                size: 26,
                color: context.primary,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      file.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      _formatSize(file.lengthSync() ?? 0),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Preview',
                onPressed: file.path == null
                    ? null
                    : () async {
                        final result = await OpenFilex.open(file.path!);
                        if (result.type != ResultType.done && context.mounted) {
                          Snack.info(result.message);
                        }
                      },
                icon: const Icon(Icons.visibility_outlined),
              ),
              IconButton(
                tooltip: 'Remove',
                onPressed: cubit.removeFile,
                icon: const Icon(Icons.delete_outline, color: Colors.red),
              ),
            ],
          ),
        );
      },
    );
  }

  String _formatSize(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) {
      return '${(bytes / 1024).toStringAsFixed(1)} KB';
    }
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }
}
