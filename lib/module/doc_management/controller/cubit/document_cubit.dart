import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:file_picker/file_picker.dart';

import '../../model/document.dart';
import '../document_repo.dart';

part 'document_state.dart';

class DocumentCubit extends Cubit<DocumentState> {
  final DocumentRepo _repo;

  DocumentCubit(this._repo) : super(const DocumentState());

  bool get hasNewFile => state.selectedFile != null;

  Future<void> pickFile() async {
    try {
      emit(state.copyWith(isPicking: true, clearError: true));

      final file = await FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'jpg', 'jpeg', 'png'],
      );

      if (file == null) {
        emit(state.copyWith(isPicking: false));
        return;
      }

      final size = file.lengthSync() ?? await file.length();

      if (size == null || size == 0) {
        emit(
          state.copyWith(
            isPicking: false,
            error: 'Unable to read selected file',
          ),
        );
        return;
      }

      // Maximum file size: 15 MB before compression.
      if (size > 15 * 1024 * 1024) {
        emit(
          state.copyWith(
            isPicking: false,
            error: 'File size should not exceed 15 MB',
          ),
        );
        return;
      }

      emit(
        state.copyWith(selectedFile: file, isPicking: false, clearError: true),
      );
    } catch (e) {
      emit(state.copyWith(isPicking: false, error: 'Unable to select file'));
    }
  }

  void removeFile() {
    emit(state.copyWith(clearFile: true, clearError: true));
  }

  Future<Document?> upload({required String folder}) async {
    final selectedFile = state.selectedFile;

    if (selectedFile == null || selectedFile.path == null) {
      emit(state.copyWith(error: 'Please select a document'));
      return null;
    }

    try {
      emit(state.copyWith(isUploading: true, clearError: true));

      final response = await _repo.uploadDocument(
        file: File(selectedFile.path!),
        folder: folder,
      );

      if (response.hasError || response.data == null) {
        emit(
          state.copyWith(
            isUploading: false,
            error: response.error ?? 'Document upload failed',
          ),
        );
        return null;
      }

      emit(state.copyWith(isUploading: false, uploadedDocument: response.data));

      return response.data;
    } catch (e) {
      emit(state.copyWith(isUploading: false, error: 'Document upload failed'));
      return null;
    }
  }

  void reset() {
    emit(const DocumentState());
  }
}
