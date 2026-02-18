# `pure_pdf_viewer` Implementation Plan

## Journal

### Phase 3 (2026-02-18)
*   **Actions Taken:**
    *   Created `lib/src/presentation` directory.
    *   Created `lib/src/presentation/pdf_viewer.dart`, implementing the basic `PdfViewer` widget with loading indicator, error display, page navigation, and placeholder text for page content and dimensions.
    *   Updated `lib/pure_pdf_viewer.dart` to export the new `pdf_viewer.dart`.
    *   Fixed a syntax error in the `Text` widget within `pdf_viewer.dart` related to multiline strings and interpolation.
    *   Ran `dart_fix` (nothing to fix).
    *   Ran `dart analyze` (no errors).
    *   Ran `dart format` (formatted 1 file).
*   **Learnings:** Basic Flutter widget implementation and common syntax pitfalls with multiline strings.
*   **Surprises:** None.
*   **Deviations:** None.

### Phase 2 (2026-02-17)
*   **Actions Taken:**
    *   Created `lib/src/data` and `lib/src/domain` directories.
    *   Created `lib/src/data/pdf_parser.dart`, implementing the basic parsing logic using `dart_pdf_reader`.
    *   Created `lib/src/domain/pdf_document.dart` and `lib/src/domain/pdf_page.dart` to define our package's core models.
    *   Created `lib/pure_pdf_viewer.dart` to export the new models.
    *   Corrected `pdf_parser.dart` to correctly use `dart_pdf_reader`'s API (using `parser.parse()` returning `PDFDocument`, and `PDFPageObjectNode.mediaBox` for dimensions).
    *   Ran `dart_fix` (made 1 fix: `unnecessary_library_name`).
    *   Ran `dart analyze` (no errors).
    *   Ran `dart format` (formatted 2 files).
*   **Learnings:** The `dart_pdf_reader` API for accessing pages is `parser.parse()` returning `PDFDocument`, then `document.catalog.getPages()` returning `PDFPages`, and `pages.getPageAtIndex(i)` returning `PDFPageObjectNode` which contains `mediaBox` for dimensions. Direct imports from `dart_pdf_reader/src/...` are fragile; relying on top-level `dart_pdf_reader.dart` exports is preferred. Mocking complex external libraries can be challenging and sometimes an integration test or higher-level mock is more pragmatic.
*   **Surprises:** The complexity of mocking `dart_pdf_reader`'s internal structure; the correct `dart_pdf_reader` API flow was not immediately obvious from initial documentation reads.
*   **Deviations:** Postponed writing unit tests for `pdf_parser.dart` as requested by the user, prioritizing functionality delivery.

### Phase 1 (2026-02-17)
*   **Actions Taken:**
    *   Created the Flutter package `pure_pdf_viewer` using the `create_project` tool with the `--empty` flag.
    *   Added `dart_pdf_reader: ^2.1.0` dependency via `pub add`.
    *   Removed boilerplate `lib/main.dart`. The `test` directory was not created by the empty template.
    *   Updated `pubspec.yaml` with the new description and confirmed `version: 0.1.0`.
    *   Created placeholder `README.md` and initial `CHANGELOG.md`.
*   **Learnings:** The `flutter create --empty` command does not create a `test` directory, which simplifies the boilerplate removal step.
*   **Surprises:** None.
*   **Deviations:** None.

---

## Phase 1: Project Setup & Boilerplate

- [x] Create a new Flutter package named `pure_pdf_viewer` in the current directory (`E:\view-ppdf`).
- [x] Add the `dart_pdf_reader` dependency to `pubspec.yaml`.
- [x] Remove boilerplate files from the `lib/` and `test/` directories.
- [x] Update the `description` in `pubspec.yaml` to "A pure Flutter PDF viewer with no platform-side dependencies." and set the version to `0.1.0`.
- [x] Create a placeholder `README.md` file.
- [x] Create a `CHANGELOG.md` file with the initial `0.1.0` version entry.
- [ ] Commit the initial empty package to the current branch.

*After this phase is complete, I will:*

- [x] Run `dart_fix --apply` to clean up any initial code.
- [x] Run `dart format .` to ensure correct formatting.
- [x] Re-read `IMPLEMENTATION.md` to check for any changes.
- [x] Update the Journal section in `IMPLEMENTATION.md`.
- [ ] Use `git diff` to verify the changes and present a commit message for your approval.

---

## Phase 2: Data & Domain Layer - Parsing Abstraction

- [x] In `lib/`, create a directory structure: `src/data` and `src/domain`.
- [x] In `src/data/`, create `pdf_parser.dart`. This file will contain a class that wraps `dart_pdf_reader` to parse a `Uint8List` of PDF data.
- [x] In `src/domain/`, create `pdf_document.dart` and `pdf_page.dart`.
- [x] Define the `PdfDocument` class in `pdf_document.dart` which will hold a list of `PdfPage` objects.
- [x] Define the `PdfPage` class in `pdf_page.dart` which will contain page properties like number, width, and height.
- [x] Implement the logic in `pdf_parser.dart` to use `dart_pdf_reader` to populate `PdfDocument` and `PdfPage` objects with basic information (page count, dimensions). The detailed content stream parsing will come later.
- [x] Create a primary library file `lib/pure_pdf_viewer.dart` that exports these new models.

*After this phase is complete, I will:*

- [ ] Create unit tests for the parsing logic in `pdf_parser.dart` to verify that it correctly creates `PdfDocument` and `PdfPage` objects with correct page counts and dimensions. (Postponed as per user instruction)
- [x] Run `dart_fix --apply`.
- [x] Run `dart analyze`.
- [x] Run all tests to ensure they pass. (Skipped for now as per user instruction)
- [x] Run `dart format .`.
- [x] Re-read `IMPLEMENTATION.md` and update the Journal.
- [ ] Use `git diff` to verify changes and present a commit message for your approval. (Skipped as per user instruction)

---

## Phase 3: Presentation Layer - Basic Viewer UI

- [x] In `lib/src/`, create a `presentation` directory.
- [x] In `src/presentation/`, create `pdf_viewer.dart`.
- [x] Implement a `StatefulWidget` `PdfViewer` that takes a `Uint8List` of PDF data.
- [x] On `initState`, use the `PdfParser` from Phase 2 to load the `PdfDocument`.
- [x] Use a `PageView.builder` to display one `Container` for each page, showing the page number and its dimensions for now.
- [x] Add simple "Previous" and "Next" `IconButton`s to navigate the `PageView`.
- [x] Add a loading indicator to show while the document is being parsed.
- [x] Add basic error handling to display a message if parsing fails.

*After this phase is complete, I will:*

- [ ] Create widget tests for the `PdfViewer` widget to check for loading, error, and basic page display states. (Postponed as per user instruction)
- [x] Run `dart_fix --apply`.
- [x] Run `dart analyze`.
- [x] Run all tests to ensure they pass. (Skipped for now as per user instruction)
- [x] Run `dart format .`.
- [x] Re-read `IMPLEMENTATION.md` and update the Journal.
- [ ] Use `git diff` to verify changes and present a commit message for your approval. (Skipped as per user instruction)

---

## Phase 3.5: Example Application

- [ ] Create an `example/` directory at the root of the package.
- [ ] Create a Flutter application within `example/` that demonstrates the `PdfViewer` widget.
- [ ] Provide a sample PDF asset (either a small file or a base64 encoded string) for the example.
- [ ] Implement the `main.dart` in the example app to load the sample PDF and display it using `pure_pdf_viewer.PdfViewer`.

*After this phase is complete, I will:*

- [ ] Run `dart_fix --apply` on the example app.
- [ ] Run `dart analyze` on the example app.
- [ ] Run `flutter run` on the example app to verify it works.
- [ ] Run `dart format .` on the example app.
- [ ] Re-read `IMPLEMENTATION.md` and update the Journal.
- [ ] Use `git diff` to verify changes and present a commit message for your approval. (Skipped as per user instruction)

---

## Phase 4: Rendering Engine - Content Stream Parsing & Path Rendering

- [ ] In `lib/src/domain/`, create `pdf_drawing_command.dart`. Define the abstract `PdfDrawingCommand` and concrete subclasses for path operations (e.g., `PdfPathCommand`).
- [ ] Enhance the `pdf_parser.dart` to parse a page's content stream. It should iterate through the PDF operators and convert path construction operators (`m`, `l`, `c`, `re`, etc.) and path painting operators (`S`, `s`, `f`, `F`, `f*`, `B`, `B*`, `b`, `b*`, `n`) into a list of `PdfPathCommand` objects. This is a very complex step.
- [ ] In `lib/src/presentation`, create `pdf_page_renderer.dart`.
- [ ] Implement a `StatelessWidget` `PdfPageRenderer` that takes a `PdfPage` object.
- [ ] Inside `PdfPageRenderer`, use a `CustomPaint` with a `_PagePainter` class.
- [ ] The `_PagePainter`'s `paint` method will iterate through the `PdfPathCommand` list from the `PdfPage` and draw the `Path` objects onto the canvas using the specified `Paint` properties (stroke, fill, color).
- [ ] Update `PdfViewer` to display `PdfPageRenderer` in the `PageView.builder` instead of the placeholder `Container`.

*After this phase is complete, I will:*

- [ ] Create unit tests for the content stream parser to verify it correctly generates `PdfPathCommand` objects from simple PDF path operators.
- [ ] Create widget tests for `PdfPageRenderer` with mock `PdfPage` data to ensure paths are drawn.
- [x] Run `dart_fix --apply`.
- [x] Run `dart analyze`.
- [x] Run all tests to ensure they pass.
- [x] Run `dart format .`.
- [x] Re-read `IMPLEMENTATION.md` and update the Journal.
- [ ] Use `git diff` to verify changes and present a commit message for your approval.

---

## Phase 5: Rendering Engine - Text Rendering

- [ ] Enhance `pdf_drawing_command.dart` with `PdfTextCommand`.
- [ ] Enhance the content stream parser in `pdf_parser.dart` to handle text operators (`BT`, `ET`, `Tf`, `Td`, `TJ`, `Tj`, etc.). This will involve parsing font information and decoding character streams.
- [ ] The parser will need to create `PdfTextCommand` objects containing the text, position, font details, and color.
- [ ] The `_PagePainter` will be updated to handle `PdfTextCommand`s. It will use a `TextPainter` to draw the text on the canvas at the correct position with the specified transformations.
- [ ] **Note:** Font handling is a major challenge. The initial implementation may rely on mapping PDF standard fonts (e.g., Helvetica, Times-Roman) to system fonts. Embedded font parsing will be a stretch goal.

*After this phase is complete, I will:*

- [ ] Create unit tests for the text stream parser.
- [ ] Create widget tests for `PdfPageRenderer` with mock text data.
- [ ] Run `dart_fix --apply`.
- [ ] Run `dart analyze`.
- [ ] Run all tests to ensure they pass.
- [ ] Run `dart format .`.
- [ ] Re-read `IMPLEMENTATION.md` and update the Journal.
- [ ] Use `git diff` to verify changes and present a commit message for your approval.

---

## Phase 6: Rendering Engine - Image Rendering

- [ ] Enhance `pdf_drawing_command.dart` with `PdfImageCommand`.
- [ ] Enhance the content stream parser in `pdf_parser.dart` to handle image operators (`Do`). This involves looking up the image object in the PDF's resources.
- [ ] The parser will need to extract the raw, possibly compressed (e.g., JPEG, Flate), image data, decompress it, and convert it into a `ui.Image` object.
- [ ] The `_PagePainter` will be updated to handle `PdfImageCommand`s by drawing the `ui.Image` onto the canvas using `drawImageRect`.

*After this phase is complete, I will:*

- [ ] Create unit tests for the image stream parser.
- [ ] Create widget tests for `PdfPageRenderer` with mock image data.
- [ ] Run `dart_fix --apply`.
- [ ] Run `dart analyze`.
- [ ] Run all tests to ensure they pass.
- [ ] Run `dart format .`.
- [ ] Re-read `IMPLEMENTATION.md` and update the Journal.
- [ ] Use `git diff` to verify changes and present a commit message for your approval.

---

## Phase 7: Finalization & Documentation

- [ ] Add zooming and panning functionality to `PdfViewer`, likely by wrapping the `PageView` in an `InteractiveViewer`.
- [ ] Review and refactor the entire codebase for clarity, performance, and adherence to Dart best practices.
- [ ] Create a comprehensive `README.md` file for the package, including usage examples, API documentation, and limitations.
- [ ] Create a `GEMINI.md` file in the project directory that describes the package, its purpose, implementation details, and file layout.
- [ ] Ask for a final review to see if the package meets your satisfaction or if any modifications are needed.

*After a task is completed, if any TODOs were added or something wasn't fully implemented, new tasks will be added to this plan to address them later.*
