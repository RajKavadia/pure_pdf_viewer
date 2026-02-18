import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:pure_pdf_viewer/pure_pdf_viewer.dart'; // Our package's exports

class PdfViewer extends StatefulWidget {
  final Uint8List pdfBytes;

  const PdfViewer({super.key, required this.pdfBytes});

  @override
  State<PdfViewer> createState() => _PdfViewerState();
}

class _PdfViewerState extends State<PdfViewer> {
  PdfDocument? _pdfDocument;
  bool _isLoading = true;
  String? _error;
  int _currentPageIndex = 0;
  PageController? _pageController;

  @override
  void initState() {
    super.initState();
    _loadPdf();
  }

  Future<void> _loadPdf() async {
    try {
      final parser = PdfParser();
      final document = await parser.parse(widget.pdfBytes);
      setState(() {
        _pdfDocument = document;
        _pageController = PageController(initialPage: _currentPageIndex);
      });
    } catch (e) {
      setState(() {
        _error = 'Failed to load PDF: $e';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _goToPreviousPage() {
    if (_pageController != null && _currentPageIndex > 0) {
      _pageController!.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    }
  }

  void _goToNextPage() {
    if (_pageController != null &&
        _pdfDocument != null &&
        _currentPageIndex < _pdfDocument!.pageCount - 1) {
      _pageController!.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_error != null) {
      return Center(
        child: Text(_error!, style: const TextStyle(color: Colors.red)),
      );
    }

    if (_pdfDocument == null) {
      return const Center(child: Text('No PDF document loaded.'));
    }

    return Scaffold(
      appBar: AppBar(title: const Text('PDF Viewer')),
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: _pdfDocument!.pageCount,
              onPageChanged: (index) {
                setState(() {
                  _currentPageIndex = index;
                });
              },
              itemBuilder: (context, index) {
                final page = _pdfDocument!.pages[index];
                return Center(
                  child: Container(
                    color: Colors.grey[200],
                    child: Text(
                      'Page ${page.pageNumber} of ${_pdfDocument!.pageCount}\nSize: ${page.width.toStringAsFixed(1)} x ${page.height.toStringAsFixed(1)}',
                      textAlign: TextAlign.center,
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: _goToPreviousPage,
                ),
                Text('${_currentPageIndex + 1} / ${_pdfDocument!.pageCount}'),
                IconButton(
                  icon: const Icon(Icons.arrow_forward),
                  onPressed: _goToNextPage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
