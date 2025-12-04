import 'package:isar/isar.dart';

part 'manga_entity.g.dart';

@collection
class MangaEntity {
  Id id = Isar.autoIncrement; // Internal ID, or use API ID

  @Index(unique: true)
  late int mangaId;

  late String title;
  String? coverImageUrl;
  String? author;
  String? description;

  @Index()
  bool isFavorite = false;

  int? lastReadChapterId;
  int? lastReadPageIndex;
  DateTime? lastReadAt;

  String? localCoverPath;
  
  // Reader settings per manga
  String? readerMode; // Store ReaderMode enum as string
  double? aspectRatio; // Store aspect ratio (0.5 to 2.0)
}
