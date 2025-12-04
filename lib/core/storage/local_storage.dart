import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'entities/manga_entity.dart';
import 'entities/chapter_entity.dart';

final appBaseDirProvider = FutureProvider<Directory>((ref) async {
  return await getApplicationDocumentsDirectory();
});

final isarProvider = Provider<Future<Isar>>((ref) async {
  final dir = await ref.watch(appBaseDirProvider.future);
  if (Isar.instanceNames.isEmpty) {
    return await Isar.open(
      [MangaEntitySchema, ChapterEntitySchema],
      directory: dir.path,
    );
  }
  return Future.value(Isar.getInstance());
});




