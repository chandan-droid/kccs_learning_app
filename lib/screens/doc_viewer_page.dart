import 'package:flutter/material.dart';
import 'package:kccs_learning_app/commons/colors.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class DocumentViewerPage extends StatelessWidget {
  final String title;
  final String pdfAssetPath;

  const DocumentViewerPage({
    super.key,
    required this.title,
    required this.pdfAssetPath,
  });

  @override
  Widget build(BuildContext context) {
    final isNetwork = pdfAssetPath.startsWith('http');

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: isNetwork
          ? SfPdfViewer.network(pdfAssetPath)
          : SfPdfViewer.asset(pdfAssetPath),
    );
  }
}
