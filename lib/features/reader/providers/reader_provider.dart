import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../core/network/models/chapter.dart';
import '../repository/reader_repository.dart';

part 'reader_provider.g.dart';

@riverpod
Future<Chapter> chapterDetails(ChapterDetailsRef ref, int chapterId) {
  return ref.watch(readerRepositoryProvider).getChapter(chapterId);
}

@riverpod
class CurrentChapter extends _$CurrentChapter {
  @override
  FutureOr<Chapter?> build(int initialChapterId) async {
     // Load initial chapter
     return await ref.read(readerRepositoryProvider).getChapter(initialChapterId);
  }

  Future<void> setChapter(int chapterId) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      return await ref.read(readerRepositoryProvider).getChapter(chapterId);
    });
  }
}








