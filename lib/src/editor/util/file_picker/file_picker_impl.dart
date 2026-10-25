import 'dart:typed_data';

import 'package:appflowy_editor/src/editor/util/file_picker/file_picker_service.dart';
import 'package:file_picker/file_picker.dart' as fp;

class FilePicker implements FilePickerService {
  @override
  Future<String?> getDirectoryPath({String? title}) {
    return fp.FilePicker.getDirectoryPath(
      dialogTitle: title,
    );
  }

  @override
  Future<FilePickerResult?> pickFiles({
    String? dialogTitle,
    String? initialDirectory,
    fp.FileType type = fp.FileType.any,
    List<String>? allowedExtensions,
    Function(fp.FilePickerStatus p1)? onFileLoading,
    bool allowMultiple = false,
    bool withData = false,
    bool withReadStream = false,
    bool lockParentWindow = false,
  }) async {
    final windowsOptions = fp.WindowsOptions(
      lockParentWindow: lockParentWindow,
    );

    final linuxOptions = fp.LinuxOptions(
      lockParentWindow: lockParentWindow,
    );

    if (allowMultiple) {
      final files = await fp.FilePicker.pickFiles(
        dialogTitle: dialogTitle,
        initialDirectory: initialDirectory,
        type: type,
        allowedExtensions: allowedExtensions,
        onFileLoading: onFileLoading,
        windowsOptions: windowsOptions,
        linuxOptions: linuxOptions,
      );

      return FilePickerResult(files);
    }

    final file = await fp.FilePicker.pickFile(
      dialogTitle: dialogTitle,
      initialDirectory: initialDirectory,
      type: type,
      allowedExtensions: allowedExtensions,
      onFileLoading: onFileLoading,
      windowsOptions: windowsOptions,
      linuxOptions: linuxOptions,
    );

    return FilePickerResult([
      if (file != null) file,
    ]);
  }

  @override
  Future<Uri?> saveFile({
    String? dialogTitle,
    required String fileName,
    required Uint8List bytes,
    String? initialDirectory,
    fp.FileType type = fp.FileType.any,
    List<String>? allowedExtensions,
    bool lockParentWindow = false,
  }) {
    return fp.FilePicker.saveFile(
      dialogTitle: dialogTitle,
      fileName: fileName,
      bytes: bytes,
      initialDirectory: initialDirectory,
      type: type,
      allowedExtensions: allowedExtensions,
      windowsOptions: fp.WindowsOptions(
        lockParentWindow: lockParentWindow,
      ),
      linuxOptions: fp.LinuxOptions(
        lockParentWindow: lockParentWindow,
      ),
    );
  }
}
