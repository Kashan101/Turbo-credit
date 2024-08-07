import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

import 'AppLoader.dart';

class ShowLoaderLayer extends StatelessWidget {
  bool startLoading;
  Widget? child;
  double? loaderSize;

  ShowLoaderLayer({this.startLoading = false, this.child, this.loaderSize});

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: startLoading,
      opacity: 0.6,
      progressIndicator: AppLoader(
        loaderSize: loaderSize,
      ),
      child: child!,
    );
  }
}
