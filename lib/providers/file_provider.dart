import 'package:flutter/material.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:dio/dio.dart';
import '../models/file_model.dart';

class FileProvider extends ChangeNotifier {
  List<FileModel> _files = [
    FileModel(
      name: 'Salveowell Account Creation.pdf',
      size: '12.6 MB',
      url: 'https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf',
    ),
    FileModel(
      name: 'Salveowell Announcements.pdf',
      size: '12.6 MB',
      url: 'https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf',
    ),
  ];

  List<FileModel> get files => _files;

  Future<void> downloadFile(FileModel file, BuildContext context) async {
    try {
      final dio = Dio();
      Directory directory = await getApplicationDocumentsDirectory();
      final savePath = '${directory.path}/${file.name}';

      await dio.download(file.url, savePath, onReceiveProgress: (received, total) {
        if (total != -1) {
          print('Download progress: ${(received / total * 100).toStringAsFixed(0)}%');
        }
      });

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('✅ Downloaded: ${file.name}'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('❌ Download failed: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
}