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

  String get _extension =>
      widget.path.split('?').first.split('.').last.toLowerCase();

  bool get _isPdf => _extension == 'pdf';

  @override
  void initState() {
    super.initState();
    log("doc path : ${widget.path}");
    _loadDocument();
  }

  void _loadDocument() {
    _documentFuture = _downloadDocument();
  }

  Future<Uint8List> _downloadDocument() async {
    // Replace with your actual Supabase Storage bucket.
    final bytes = await Supabase.instance.client.storage
        .from('documents')
        .download(widget.path);

    return bytes;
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
            return ErrorStateView(retryOnTap: _retry);
          }

          if (!snapshot.hasData) {
            return const Center(child: Text('Document not found'));
          }

          final bytes = snapshot.data!;

          if (_isPdf) {
            return PdfViewer.data(bytes, sourceName: widget.path);
          }

          if (['jpg', 'jpeg', 'png'].contains(_extension)) {
            return InteractiveViewer(
              minScale: 0.5,
              maxScale: 5,
              child: Center(
                child: Image.memory(
                  bytes,
                  fit: BoxFit.contain,
                  errorBuilder: (_, _, _) {
                    return const Text('Unable to display image');
                  },
                ),
              ),
            );
          }

          return const Center(child: Text('Unsupported document format'));
        },
      ),
    );
  }
}
