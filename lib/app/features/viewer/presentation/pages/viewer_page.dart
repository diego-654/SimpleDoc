import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:simple_docs/app/features/viewer/domain/entities/viewer_file.dart';
import '../providers/viewer_provider.dart';
import '../renderers/pdf_rederer.dart';

class ViewerPage extends ConsumerStatefulWidget {
  const ViewerPage({super.key});

  @override
  ConsumerState<ViewerPage> createState() => _ViewerPageState();
}

class _ViewerPageState extends ConsumerState<ViewerPage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final viewerState = ref.watch(viewerProvider);

    return Scaffold(
      appBar: AppBar(title: Text(viewerState.file?.name ?? 'Viewer')),
      body: switch ((viewerState.isLoading, viewerState.file)) {
        (true, _) => const Center(child: CircularProgressIndicator()),
        (_, null) => Center(
          child: TextButton(
            onPressed: () {
              ref
                  .read(viewerProvider.notifier)
                  .openFile('assets/docsPrueba/informe.pdf');
            },
            child: const Text('Seleccionar Archivo'),
          ),
        ),
        _ => ViewerRenderer(state: viewerState),
      },
    );
  }
}

class ViewerRenderer extends StatelessWidget {
  final ViewerState state;

  const ViewerRenderer({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final file = state.file;

    if (file == null) {
      return const Center(child: Text('No hay archivo cargado'));
    }

    // if (file.openMode == ViewerOpenMode.external) {
    //   return ExternalRenderer(file: file);
    // }

    // if (file.openMode == ViewerOpenMode.unsupported) {
    //   return UnsupportedRenderer(file: file);
    // }

    switch (file.type) {
      case ViewerFileType.pdf:
        return PdfRenderer(file: file);

      // case ViewerFileType.image:
      //   return ImageRenderer(file: file);

      // case ViewerFileType.text:
      //   return TextRenderer(file: file);

      // case ViewerFileType.spreadsheet:
      //   return SpreadsheetRenderer(file: file);

      // case ViewerFileType.officeDocument:
      // case ViewerFileType.presentation:
      // case ViewerFileType.unsupported:
      //   return UnsupportedRenderer(file: file);
      case ViewerFileType.image:
        // TODO: Handle this case.
        throw UnimplementedError();
      case ViewerFileType.text:
        // TODO: Handle this case.
        throw UnimplementedError();
      case ViewerFileType.spreadsheet:
        // TODO: Handle this case.
        throw UnimplementedError();
      case ViewerFileType.officeDocument:
        // TODO: Handle this case.
        throw UnimplementedError();
      case ViewerFileType.presentation:
        // TODO: Handle this case.
        throw UnimplementedError();
      case ViewerFileType.unsupported:
        // TODO: Handle this case.
        throw UnimplementedError();
    }
  }
}
