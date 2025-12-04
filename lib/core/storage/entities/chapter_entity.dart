import 'package:isar/isar.dart';

part 'chapter_entity.g.dart';

@collection
class ChapterEntity {
  Id id = Isar.autoIncrement;

  @Index()
  late int chapterId;

  @Index()
  late int mangaId;

  late String title;
  late int chapterNumber;
  
  List<String>? pageUrls; // Remote URLs
  List<String>? localPagePaths; // Local file paths

  bool isDownloaded = false;
}








