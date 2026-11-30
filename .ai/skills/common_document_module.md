Common Document Management Module

Implement a reusable doc_management feature module for Flutter + Supabase.

Purpose

A common module for picking, compressing, uploading, and reading documents. Initially used for lease agreements (PDF), but should support future modules such as maintenance attachments, property documents, and images.

Architecture

features/
  doc_management/
    model/
      document.dart
    repo/
      document_repo.dart
    controller/
      document_cubit.dart
      document_state.dart
    view/
      widgets/
        document_picker.dart
        document_card.dart

Technology

Flutter + Dart

Supabase Storage

Freezed for Document model.

Equatable for Cubit state (no Freezed).

file_picker for file selection.

file_compression_plus for PDF/image compression.

path_provider if temporary file management is required.

open_filex for local document preview.

Model

Create a reusable Document model containing:

name

path (Supabase storage path)

size

contentType

createdAt

Use Freezed and JSON serialization. Do not use _model suffixes.

Repository

DocumentRepo responsibilities:

Compress PDF/images.

Upload files to Supabase Storage.

Return uploaded Document information.

Generate signed URLs for viewing private documents.

Follow existing project conventions:

Use Supabase.instance.client.

Return DataResponse<T>.

Handle errors using errorlog("DocumentRepo.methodName", e, stack).

Do not introduce unnecessary abstractions or services.

Storage

Use one private Supabase Storage bucket:

documents

Organize files by feature:

documents/
  {user_id}/
    leases/{lease_id}/{filename}
    maintenance/{request_id}/{filename}
    properties/{property_id}/{filename}

Store the storage path in PostgreSQL, not a public URL.

Generate signed URLs on demand when viewing documents. Apply RLS and verify access through the related property, lease, or request relationship.

Cubit

Handle:

File picking.

File validation.

Selected-file state.

Local file removal.

Upload loading state.

Upload errors.

Successful upload returning Document.

Use Equatable for state.

Supported Files

Initially:

PDF

JPG

JPEG

PNG

Maximum original file size: 15 MB.

Compression:

Images: quality 75–80, maximum dimensions 1920 × 1080.

PDFs: best available compression.

Do not use a compressed file if it is larger than the original.

UI Requirements

Common DocumentPicker widget:

When no file is selected:

Outlined dotted-border card.

Approximately 140–160 px height.

Material upload/file icon.

Text indicating supported formats and maximum size.

Tap to open native file picker.

When a file is selected:

Compact card approximately 50–60 px height.

File icon.

Filename with ellipsis overflow.

File size.

Right-aligned preview button.

Delete/remove button.

Preview should open the locally selected document.

Delete should only clear the local selection, never delete an existing Supabase document.

Critical Upload Workflow

Uploading must NOT happen immediately after picking a file.

Required workflow:

User selects a document.

Display the selected file locally.

User can preview or remove it.

User clicks Continue.

Validate all other form fields.

Only after successful validation, upload the document.

Return the uploaded Document.

Save Document.path in the relevant database record.

For new leases, create the lease first to obtain its ID, then upload and update its document path.

For editing, retain the existing document path unless a new file is selected.

Important MVP Constraints

Keep the module reusable.

No separate document database table initially.

No background uploads.

No unnecessary caching, retries, or upload infrastructure.

No separate service layer.

Keep file selection, uploading, and database operations separate.

Target Android/iOS initially; Web support is not required.

Priority: Simple implementation, reusable UI, reliable compression, private storage, and upload only after form validation.