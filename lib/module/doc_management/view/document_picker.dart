import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:naseem/core/core.dart';
import 'package:naseem/core/utils/snackbar_manager.dart';
import 'package:open_filex/open_filex.dart';

import '../controller/cubit/document_cubit.dart';
import 'document_viewer_screen.dart';

class DocumentPicker extends StatefulWidget {
  final String? existingPath;
  final DocumentCubit? cubit;
  final String? label;
  final bool readOnly;
  final VoidCallback? onExistingRemoved;

  const DocumentPicker({
    super.key,
    this.existingPath,
    this.cubit,
    this.label,
    this.readOnly = false,
    this.onExistingRemoved,
  });

  @override
  State<DocumentPicker> createState() => _DocumentPickerState();
}

class _DocumentPickerState extends State<DocumentPicker> {
  bool _showExisting = true;

  @override
  void didUpdateWidget(covariant DocumentPicker oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.existingPath != widget.existingPath &&
        widget.existingPath != null &&
        widget.existingPath!.isNotEmpty) {
      _showExisting = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final activeCubit = widget.cubit ?? context.read<DocumentCubit>();

    return BlocConsumer<DocumentCubit, DocumentState>(
      bloc: activeCubit,
      listener: (context, state) {
        if (state.error != null && state.error!.isNotEmpty) {
          Snack.error(state.error!);
        }
      },
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.label != null && widget.label!.trim().isNotEmpty) ...[
              Text(
                widget.label!,
                style: context.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: AppConsts.pMicro),
            ],
            _buildContent(context, activeCubit, state),
          ],
        );
      },
    );
  }

  Widget _buildContent(
    BuildContext context,
    DocumentCubit cubit,
    DocumentState state,
  ) {
    if (state.selectedFile == null) {
      final hasExisting =
          _showExisting &&
          widget.existingPath != null &&
          widget.existingPath!.trim().isNotEmpty;

      if (hasExisting) {
        return Container(
          height: 60,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            border: Border.all(color: context.secondary.withValues(alpha: 0.5)),
            borderRadius: BorderRadius.circular(AppConsts.rSmall),
          ),
          child: Row(
            children: [
              Icon(
                Icons.insert_drive_file_outlined,
                size: 26,
                color: context.primary,
              ),
              const SizedBox(width: AppConsts.pSmall),
              Expanded(
                child: Text(
                  widget.existingPath!.split('/').last,
                  style: context.bodyMedium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              IconButton(
                tooltip: 'View Document',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          DocumentViewerScreen(path: widget.existingPath!),
                    ),
                  );
                },
                icon: Icon(Icons.visibility_outlined, color: context.secondary),
              ),
              if (!widget.readOnly)
                IconButton(
                  tooltip: 'Remove',
                  onPressed: () {
                    setState(() => _showExisting = false);
                    widget.onExistingRemoved?.call();
                  },
                  icon: Icon(Icons.delete_outline, color: context.error),
                ),
            ],
          ),
        );
      }

      if (widget.readOnly) {
        return Container(
          height: 56,
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            border: Border.all(color: context.surface),
            borderRadius: BorderRadius.circular(AppConsts.rSmall),
          ),
          child: Row(
            children: [
              Icon(
                Icons.insert_drive_file_outlined,
                size: 22,
                color: context.secondaryContainer,
              ),
              const SizedBox(width: AppConsts.pSmall),
              Text(
                'Not uploaded',
                style: context.bodyMedium?.copyWith(
                  color: context.secondaryContainer,
                ),
              ),
            ],
          ),
        );
      }

      return InkWell(
        onTap: state.isPicking ? null : cubit.pickFile,
        borderRadius: BorderRadius.circular(AppConsts.rMedium),
        child: DottedBorder(
          options: RoundedRectDottedBorderOptions(
            color: context.surface,
            radius: const Radius.circular(AppConsts.rMedium),
            dashPattern: const [6, 4],
            strokeWidth: 1.2,
          ),
          child: SizedBox(
            height: 140,
            width: double.infinity,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.cloud_upload_outlined,
                  size: 34,
                  color: context.secondaryContainer,
                ),
                const SizedBox(height: AppConsts.pSmall),
                Text(
                  state.isPicking ? 'Selecting file...' : 'Upload document',
                  style: context.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'PDF, JPG, PNG · Max 15 MB',
                  style: context.bodySmall?.copyWith(
                    color: context.secondaryContainer,
                  ),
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
        borderRadius: BorderRadius.circular(AppConsts.rSmall),
      ),
      child: Row(
        children: [
          Icon(
            Icons.insert_drive_file_outlined,
            size: 26,
            color: context.primary,
          ),
          const SizedBox(width: AppConsts.pSmall),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  file.name,
                  style: context.bodyMedium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  _formatSize(file.lengthSync() ?? 0),
                  style: context.bodySmall?.copyWith(
                    color: context.secondaryContainer,
                  ),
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
            icon: Icon(Icons.visibility_outlined, color: context.secondary),
          ),
          if (!widget.readOnly)
            IconButton(
              tooltip: 'Remove',
              onPressed: cubit.removeFile,
              icon: Icon(Icons.delete_outline, color: context.error),
            ),
        ],
      ),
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
