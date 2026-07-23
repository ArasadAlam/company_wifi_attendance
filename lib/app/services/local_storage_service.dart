import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';

import '../../../app/data/models/attendance_model.dart';

class LocalStorageService {
  final String storageKey;

  LocalStorageService({required this.storageKey});

  /// Get File Path
  Future<File> _getFile() async {
    final dir = await getApplicationDocumentsDirectory();
    return File('${dir.path}/$storageKey.json');
  }

  /// SAVE ATTENDANCE
  Future<void> saveAttendance(AttendanceModel model) async {
    final file = await _getFile();

    List<AttendanceModel> list = await getAttendanceList();
    list.add(model);

    await file.writeAsString(jsonEncode(
      list.map((e) => e.toJson()).toList(),
    ));
  }

  /// GET LIST
  Future<List<AttendanceModel>> getAttendanceList() async {
    try {
      final file = await _getFile();

      if (!await file.exists()) return [];

      final content = await file.readAsString();
      final List data = jsonDecode(content);

      return data.map((e) => AttendanceModel.fromJson(e)).toList();
    } catch (e) {
      return [];
    }
  }

  /// CLEAR
  Future<void> clearAll() async {
    final file = await _getFile();
    if (await file.exists()) {
      await file.delete();
    }
  }

  /// SAVE IMAGE
  Future<String> saveImage(File image) async {
    final dir = await getApplicationDocumentsDirectory();
    final newPath =
        '${dir.path}/${DateTime.now().millisecondsSinceEpoch}.png';

    final newImage = await image.copy(newPath);
    return newImage.path;
  }
}