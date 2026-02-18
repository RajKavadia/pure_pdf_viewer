import 'dart:typed_data';
import 'package:dart_pdf_reader/dart_pdf_reader.dart' as pdf_reader;
import '../domain/pdf_document.dart' as pure_pdf_viewer;
import '../domain/pdf_page.dart' as pure_pdf_viewer;

class PdfParser {
  final pdf_reader.PDFParser? _pdfReaderParser;
  final pdf_reader.RandomAccessStream? _stream;

  PdfParser({
    pdf_reader.PDFParser? pdfReaderParser,
    pdf_reader.RandomAccessStream? stream,
  }) : _pdfReaderParser = pdfReaderParser,
       _stream = stream;

  Future<pure_pdf_viewer.PdfDocument> parse(Uint8List bytes) async {
    final stream = _stream ?? pdf_reader.ByteStream(bytes);
    final parser = _pdfReaderParser ?? pdf_reader.PDFParser(stream);
    final parsedPdfReaderDocument = await parser.parse(); // Corrected line

    final catalog = await parsedPdfReaderDocument.catalog;
    final pdfPages = await catalog.getPages();

    final pages = <pure_pdf_viewer.PdfPage>[];
    for (var i = 0; i < pdfPages.pageCount; i++) {
      final page = pdfPages.getPageAtIndex(i);
      pages.add(
        pure_pdf_viewer.PdfPage(
          pageNumber: i + 1,
          width: page.mediaBox.width,
          height: page.mediaBox.height,
        ),
      );
    }

    return pure_pdf_viewer.PdfDocument(pages: pages);
  }
}
