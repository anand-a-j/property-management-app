import 'dart:developer';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:naseem/core/widgets/error_state_view.dart';
import 'package:pdfrx/pdfrx.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class DocumentViewerScreen extends StatefulWidget {
  final String path;

  const DocumentViewerScreen({super.key, required this.path});

  @override
  State<DocumentViewerScreen> createState() => _DocumentViewerScreenState();
}

class _DocumentViewerScreenState extends State<DocumentViewerScreen> {
  late Future<Uint8List> _documentFuture;

  String get _extension {
    final cleanPath = Uri.parse(widget.path).path;
    return cleanPath.split('.').last.toLowerCase();
  }

  bool get _isPdf => _extension == 'pdf';

  bool get _isImage =>
      ['jpg', 'jpeg', 'png', 'webp', 'gif'].contains(_extension);

  @override
  void initState() {
    super.initState();
    _loadDocument();
  }

  void _loadDocument() {
    _documentFuture = _downloadDocument();
  }

  Future<Uint8List> _downloadDocument() async {
    final filePath = widget.path.startsWith('documents/')
        ? widget.path.substring('documents/'.length)
        : widget.path;

    log('Bucket: documents');
    log('File path: $filePath');

    return await Supabase.instance.client.storage
        .from('documents')
        .download(filePath);
  }

  void _retry() {
    setState(() {
      _loadDocument();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Document Viewer')),
      body: FutureBuilder<Uint8List>(
        future: _documentFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            log("error : ${snapshot.error.toString()}");
            return ErrorStateView(retryOnTap: _retry);
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('Document not found'));
          }

          final bytes = snapshot.data!;

          if (_isPdf) {
            return PdfViewer.data(bytes, sourceName: widget.path);
          }

          if (_isImage) {
            return InteractiveViewer(
              minScale: 0.5,
              maxScale: 5,
              child: Center(
                child: Image.memory(
                  bytes,
                  fit: BoxFit.contain,
                  errorBuilder: (_, _, _) {
                    return const Center(child: Text('Unable to display image'));
                  },
                ),
              ),
            );
          }

          return Center(
            child: Text('Unsupported document format: $_extension'),
          );
        },
      ),
    );
  }
}
