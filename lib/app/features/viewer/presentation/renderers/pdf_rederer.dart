import 'package:flutter/material.dart';
import '../../domain/entities/viewer_file.dart';

class PdfRenderer extends StatelessWidget {
  final ViewerFile file;

  const PdfRenderer({
    super.key,
    required this.file,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(
          'PDF Renderer\n\nArchivo: ${file.name}\nRuta: ${file.path}\n\nAquí luego conectas un visor PDF.',
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}