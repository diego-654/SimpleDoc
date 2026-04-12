import '../../domain/entities/viewer_file.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final viewerProvider = StateNotifierProvider<ViewerNotifier, ViewerState>((
  ref,
) {
  return ViewerNotifier();
});

class ViewerNotifier extends StateNotifier<ViewerState> {
  ViewerNotifier() : super(const ViewerState());

  Future<void> openFile(String path) async {
    state = state.copyWith(isLoading: true, clearError: true);

    try {
      final file = ViewerFile.fromPath(path);

      state = state.copyWith(
        file: file,
        isLoading: false,
        currentPage: 1,
        zoom: 1.0,
        searchQuery: '',
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'No se pudo abrir el archivo.',
      );
    }
  }

  void setPage(int page) {
    state = state.copyWith(currentPage: page);
  }

  void setZoom(double zoom) {
    state = state.copyWith(zoom: zoom);
  }

  void setSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }

  void clearError() {
    state = state.copyWith(clearError: true);
  }

  //cargar archivo
  // Future<ViewerFile> uploadFile() async {
    
  // }
}

class ViewerState {
  final ViewerFile? file;
  final bool isLoading;
  final String? errorMessage;
  final int currentPage;
  final double zoom;
  final String searchQuery;

  const ViewerState({
    this.file,
    this.isLoading = false,
    this.errorMessage,
    this.currentPage = 1,
    this.zoom = 1.0,
    this.searchQuery = '',
  });

  ViewerState copyWith({
    ViewerFile? file,
    bool? isLoading,
    String? errorMessage,
    int? currentPage,
    double? zoom,
    String? searchQuery,
    bool clearError = false,
  }) {
    return ViewerState(
      file: file ?? this.file,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      currentPage: currentPage ?? this.currentPage,
      zoom: zoom ?? this.zoom,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }
}
