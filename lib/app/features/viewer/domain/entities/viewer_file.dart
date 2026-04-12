enum ViewerOpenMode {
  internal,
  external,
  unsupported,
}

enum ViewerFileType {
  pdf,
  image,
  text,
  spreadsheet,
  officeDocument,
  presentation,
  unsupported,
}
class ViewerFile {
  final String path;
  final String name;
  final ViewerFileType type;
  final ViewerOpenMode openMode;

  const ViewerFile({
    required this.path,
    required this.name,
    required this.type,
    required this.openMode,
  });

  factory ViewerFile.fromPath(String path) {
    final fileName = path.split(RegExp(r'[\\/]')).last;
    final lower = path.toLowerCase();

    if (lower.endsWith('.pdf')) {
      return ViewerFile(
        path: path,
        name: fileName,
        type: ViewerFileType.pdf,
        openMode: ViewerOpenMode.internal,
      );
    }

    if (lower.endsWith('.png') ||
        lower.endsWith('.jpg') ||
        lower.endsWith('.jpeg') ||
        lower.endsWith('.webp')) {
      return ViewerFile(
        path: path,
        name: fileName,
        type: ViewerFileType.image,
        openMode: ViewerOpenMode.internal,
      );
    }

    if (lower.endsWith('.txt') ||
        lower.endsWith('.md') ||
        lower.endsWith('.log')) {
      return ViewerFile(
        path: path,
        name: fileName,
        type: ViewerFileType.text,
        openMode: ViewerOpenMode.internal,
      );
    }

    if (lower.endsWith('.csv')) {
      return ViewerFile(
        path: path,
        name: fileName,
        type: ViewerFileType.spreadsheet,
        openMode: ViewerOpenMode.internal,
      );
    }

    if (lower.endsWith('.xls') || lower.endsWith('.xlsx')) {
      return ViewerFile(
        path: path,
        name: fileName,
        type: ViewerFileType.spreadsheet,
        openMode: ViewerOpenMode.external,
      );
    }

    if (lower.endsWith('.doc') || lower.endsWith('.docx')) {
      return ViewerFile(
        path: path,
        name: fileName,
        type: ViewerFileType.officeDocument,
        openMode: ViewerOpenMode.external,
      );
    }

    if (lower.endsWith('.ppt') || lower.endsWith('.pptx')) {
      return ViewerFile(
        path: path,
        name: fileName,
        type: ViewerFileType.presentation,
        openMode: ViewerOpenMode.external,
      );
    }

    return ViewerFile(
      path: path,
      name: fileName,
      type: ViewerFileType.unsupported,
      openMode: ViewerOpenMode.unsupported,
    );
  }
}