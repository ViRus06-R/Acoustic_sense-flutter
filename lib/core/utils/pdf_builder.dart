import 'package:flutter/services.dart' show rootBundle;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

/// Builds a simple tabular PDF: title, filters, summary and a table.
abstract final class PdfBuilder {
  static Future<List<int>> tableReport({
    required String title,
    required List<String> filters,
    required List<(String, String)> summary,
    required List<String> columns,
    required List<List<String>> rows,
    String? footer,
  }) async {
    pw.ThemeData? theme;
    try {
      final regular = pw.Font.ttf(
        await rootBundle.load('assets/fonts/Inter-Regular.ttf'),
      );
      final bold = pw.Font.ttf(
        await rootBundle.load('assets/fonts/Inter-SemiBold.ttf'),
      );
      theme = pw.ThemeData.withFont(base: regular, bold: bold);
    } catch (_) {
      theme = null; // Falls back to the built-in Helvetica.
    }

    const teal = PdfColor.fromInt(0xFF0FA3A0);
    const navy = PdfColor.fromInt(0xFF0F1B2D);
    const muted = PdfColor.fromInt(0xFF6B7280);
    const border = PdfColor.fromInt(0xFFE4E8EE);

    final doc = pw.Document(title: title, author: 'Acoustic Sense');
    doc.addPage(
      pw.MultiPage(
        theme: theme,
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        footer: (ctx) => pw.Align(
          alignment: pw.Alignment.centerRight,
          child: pw.Text(
            '${footer ?? 'Acoustic Sense'}  ·  page ${ctx.pageNumber}/${ctx.pagesCount}',
            style: const pw.TextStyle(fontSize: 8, color: muted),
          ),
        ),
        build: (ctx) => [
          pw.Text(
            title,
            style: const pw.TextStyle(
              fontSize: 20,
              fontWeight: pw.FontWeight.bold,
              color: navy,
            ),
          ),
          pw.SizedBox(height: 6),
          if (filters.isNotEmpty)
            pw.Text(
              filters.join('  ·  '),
              style: const pw.TextStyle(fontSize: 9, color: muted),
            ),
          pw.SizedBox(height: 14),
          if (summary.isNotEmpty)
            pw.Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final s in summary)
                  pw.Container(
                    width: 120,
                    padding: const pw.EdgeInsets.all(8),
                    decoration: pw.BoxDecoration(
                      border: pw.Border.all(color: border),
                      borderRadius: pw.BorderRadius.circular(6),
                    ),
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          s.$1,
                          style: const pw.TextStyle(fontSize: 8, color: muted),
                        ),
                        pw.SizedBox(height: 2),
                        pw.Text(
                          s.$2,
                          style: const pw.TextStyle(
                            fontSize: 14,
                            fontWeight: pw.FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          pw.SizedBox(height: 16),
          if (rows.isEmpty)
            pw.Text(
              'No rows for these filters.',
              style: const pw.TextStyle(color: muted),
            )
          else
            pw.TableHelper.fromTextArray(
              headers: columns,
              data: rows,
              headerStyle: const pw.TextStyle(
                fontSize: 8,
                fontWeight: pw.FontWeight.bold,
                color: PdfColors.white,
              ),
              headerDecoration: const pw.BoxDecoration(color: teal),
              cellStyle: const pw.TextStyle(fontSize: 8),
              cellPadding: const pw.EdgeInsets.symmetric(
                horizontal: 4,
                vertical: 3,
              ),
              border: pw.TableBorder.all(color: border, width: 0.5),
            ),
        ],
      ),
    );
    return doc.save();
  }
}
