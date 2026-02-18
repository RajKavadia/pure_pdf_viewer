import 'pdf_page.dart';

class PdfDocument {
  final List<PdfPage> pages;

  PdfDocument({required this.pages});

  int get pageCount => pages.length;
}
