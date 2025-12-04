import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'models/api_response.dart';
import 'models/manga.dart';
import 'models/chapter.dart';
import 'models/auth.dart';
import 'models/page.dart';
import 'models/announcement.dart';
import 'models/banner.dart';
import 'models/avatar_config.dart';
import 'dio_provider.dart';

part 'api_client.g.dart';

@RestApi()
abstract class ApiClient {
  factory ApiClient(Dio dio, {String baseUrl}) = _ApiClient;

  // Auth
  @POST('/api/auth/login')
  Future<ApiResponse<AuthResponse>> login(@Body() AuthRequest request);

  @POST('/api/auth/register')
  Future<ApiResponse<AuthResponse>> register(@Body() RegisterRequest request);

  // Manga List
  @GET('/api/manga')
  Future<ApiResponse<Page<Manga>>> getAllManga({
    @Query('page') int page = 0,
    @Query('size') int size = 20,
    @Query('sort') String? sort,
  });

  // Manga by tag
  @GET('/api/manga/tag/{tag}')
  Future<ApiResponse<Page<Manga>>> getMangaByTag(
    @Path('tag') String tag, {
    @Query('page') int page = 0,
    @Query('size') int size = 20,
    @Query('sort') String? sort,
  });

  // Tags
  @GET('/api/manga/tags')
  Future<ApiResponse<List<String>>> getTags();

  @GET('/api/manga/popular')
  Future<ApiResponse<Page<Manga>>> getPopularManga({
    @Query('page') int page = 0,
    @Query('size') int size = 20,
  });

  @GET('/api/manga/new')
  Future<ApiResponse<Page<Manga>>> getNewManga({
    @Query('page') int page = 0,
    @Query('size') int size = 20,
  });

  @GET('/api/manga/recommended')
  Future<ApiResponse<Page<Manga>>> getRecommendedManga({
    @Query('page') int page = 0,
    @Query('size') int size = 20,
  });

  @GET('/api/manga/search')
  Future<ApiResponse<Page<Manga>>> searchManga(
    @Query('keyword') String keyword, {
    @Query('page') int page = 0,
    @Query('size') int size = 20,
    @Query('tag') String? tag,
    @Query('sort') String? sort,
  });

  // Manga Details
  @GET('/api/manga/{id}')
  Future<ApiResponse<Manga>> getMangaById(@Path('id') int id);

  @GET('/api/manga/{id}/related')
  Future<ApiResponse<List<Manga>>> getRelatedManga(@Path('id') int id,
      {@Query('limit') int limit = 6});

  // Chapters
  @GET('/api/chapters/manga/{mangaId}')
  Future<ApiResponse<List<Chapter>>> getChaptersByMangaId(
      @Path('mangaId') int mangaId);

  @GET('/api/chapters/{id}')
  Future<ApiResponse<Chapter>> getChapterById(@Path('id') int id);

  // Favorites
  @GET('/api/favorites')
  Future<ApiResponse<Page<Manga>>> getUserFavorites({
    @Query('page') int page = 0,
    @Query('size') int size = 20,
  });

  @POST('/api/favorites/{mangaId}')
  Future<ApiResponse<dynamic>> addFavorite(@Path('mangaId') int mangaId);

  @DELETE('/api/favorites/{mangaId}')
  Future<ApiResponse<dynamic>> removeFavorite(@Path('mangaId') int mangaId);

  @GET('/api/favorites/{mangaId}/status')
  Future<ApiResponse<bool>> isFavorite(@Path('mangaId') int mangaId);

  // Announcements
  @GET('/api/announcements')
  Future<ApiResponse<List<Announcement>>> getAnnouncements();

  // Banners
  @GET('/api/banners')
  Future<ApiResponse<List<BannerItem>>> getBanners();

  // Avatars
  @GET('/api/avatars')
  Future<ApiResponse<AvatarConfig>> getAvatars();
}

final apiClientProvider = Provider<ApiClient>((ref) {
  return ApiClient(ref.watch(dioProvider));
});
