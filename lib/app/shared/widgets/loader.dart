import 'package:flutter/material.dart';

final GlobalKey<_LoaderContentState> _loaderKey =
    GlobalKey<_LoaderContentState>();

class Loader {
  static show([String message = 'Cargando']) {
    if (_loaderKey.currentState != null) {
      _loaderKey.currentState!.show(message);
    }
  }

  static dissmiss() {
    if (_loaderKey.currentState != null) {
      _loaderKey.currentState!.dismiss();
    }
  }
}

class LoaderProvider extends StatelessWidget {
  const LoaderProvider({super.key, this.child});
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return _LoaderContent(key: _loaderKey, child: child);
  }
}

class _LoaderContent extends StatefulWidget {
  const _LoaderContent({super.key, this.child});

  final Widget? child;

  @override
  State<_LoaderContent> createState() => _LoaderContentState();
}

class _LoaderContentState extends State<_LoaderContent> {
  bool showLoader = false;
  String message = 'Cargando';

  show([String message = 'Cargando']) {
    setState(() {
      showLoader = true;
      message = message;
    });
  }

  dismiss() {
    setState(() {
      showLoader = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        if (widget.child != null) widget.child!,
        if (showLoader)
          Container(
            color: Color(0xFF14205B).withOpacity(0.5),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const CircularProgressIndicator(color: Colors.white),
                    const SizedBox(width: 20),
                    Text(
                      '$message...',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.left,
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}
