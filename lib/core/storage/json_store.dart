import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';

class JsonStore {
  JsonStore._();
  static final JsonStore instance = JsonStore._();
  Directory? _dir;

  Future<void> init() async {
    _dir ??= await getApplicationDocumentsDirectory();
  }

  Future<File> _file(String name) async {
    await init();
    final f = File('${_dir!.path}/$name.json');
    if (!await f.exists()) await f.writeAsString('[]');
    return f;
  }

  Future<List<Map<String, dynamic>>> load(String name) async {
    try {
      final f = await _file(name);
      final raw = await f.readAsString();
      if (raw.trim().isEmpty) return [];
      return (jsonDecode(raw) as List).map((e) => Map<String, dynamic>.from(e as Map)).toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> save(String name, List<Map<String, dynamic>> items) async {
    final f = await _file(name);
    await f.writeAsString(jsonEncode(items));
  }
}
