part of 'document_cubit.dart';

class DocumentState extends Equatable {
  final PlatformFile? selectedFile;
  final Document? uploadedDocument;
  final bool isPicking;
  final bool isUploading;
  final String? error;

  const DocumentState({
    this.selectedFile,
    this.uploadedDocument,
    this.isPicking = false,
    this.isUploading = false,
    this.error,
  });

  DocumentState copyWith({
    PlatformFile? selectedFile,
    Document? uploadedDocument,
    bool? isPicking,
    bool? isUploading,
    String? error,
    bool clearFile = false,
    bool clearError = false,
  }) {
    return DocumentState(
      selectedFile: clearFile ? null : selectedFile ?? this.selectedFile,
      uploadedDocument: uploadedDocument ?? this.uploadedDocument,
      isPicking: isPicking ?? this.isPicking,
      isUploading: isUploading ?? this.isUploading,
      error: clearError ? null : error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [
    selectedFile,
    uploadedDocument,
    isPicking,
    isUploading,
    error,
  ];
}
