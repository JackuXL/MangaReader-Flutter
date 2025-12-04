import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'app_title': 'Manga App',
      'home': 'Home',
      'library': 'Library',
      'settings': 'Settings',
      'search_hint': 'Search manga...',
      'popular_updates': 'Popular Updates',
      'new_releases': 'New Releases',
      'recommended': 'Recommended',
      'no_manga_found': 'No manga found',
      'error': 'Error',
      'login': 'Login',
      'register': 'Register',
      'username': 'Username',
      'email': 'Email',
      'password': 'Password',
      'dont_have_account': "Don't have an account?",
      'already_have_account': 'Already have an account?',
      'favorites': 'Favorites',
      'downloads': 'Downloads',
      'dark_mode': 'Dark Mode',
      'language': 'Language',
      'select_language': 'Select Language',
      'logout': 'Logout',
      'manga_details': 'Manga Details',
      'chapters': 'Chapters',
      'description': 'Description',
      'no_description': 'No description available.',
      'completed': 'Completed',
      'ongoing': 'Ongoing',
      'start_reading': 'Start Reading',
      'add_to_favorites': 'Add to Favorites',
      'remove_from_favorites': 'Remove from Favorites',
      'download': 'Download',
      'related_manga': 'Related Manga',
      'chapter': 'Chapter',
      'reading_mode': 'Reading Mode',
      'auto': 'Auto',
      'vertical': 'Vertical',
      'horizontal_rtl': 'Right to Left',
      'horizontal_ltr': 'Left to Right',
      'webtoon': 'Webtoon',
      'grayscale': 'Grayscale',
      'crop_borders': 'Crop Borders',
      'low_quality': 'Low Quality',
      'background_color': 'Background Color',
      'skip_duplicates': 'Skip Duplicates',
      'save_image': 'Save Image',
      'permission_denied': 'Permission denied',
      'image_saved': 'Image saved',
      'save_failed': 'Save failed',
      'download_started': 'Download started',
      'user_info': 'User Information',
      'no_email': 'No email',
      'active_downloads': 'Active Downloads',
      'queued': 'Queued',
      'downloading': 'Downloading',
      'no_background_download':
          'Please keep the app running in the foreground during the download.',
      'continue_reading': 'Continue Reading',
      'last_read_page': 'Last read: Page ',
      'page_suffix': '',
      'no_next_chapter': 'No next chapter',
      'no_previous_chapter': 'No previous chapter',
      'theme': 'Theme',
      'light_mode': 'Light Mode',
      'scale_type': 'Scale Type',
      'contain': 'Contain',
      'cover_crop': 'Cover',
      'fit_width': 'Fit Width',
      'fit_height': 'Fit Height',
      'aspect_ratio': 'Aspect Ratio',
      'added_to_favorites': 'Added to favorites',
      'removed_from_favorites': 'Removed from favorites',
      'login_required': 'Login required',
      'login_required_message': 'Please login to use this feature',
      'announcement': 'Announcement',
      'dont_show_again': "Don't show again",
      'confirm': 'OK',
      'filter': 'Filter',
      'reset': 'Reset',
      'sort_by': 'Sort By',
      'default_sort': 'Default',
      'latest_update': 'Latest Update',
      'newest': 'Newest',
      'tags': 'Tags',
      'all': 'All',
      'no_tags_found': 'No tags found',
      'grid_columns': 'Grid Columns',
      'portrait': 'Portrait',
      'landscape': 'Landscape',
      'cancel': 'Cancel',
      'offline': 'You are offline',
      'offline_hint': 'Only cached content is available',
      'view_cached_manga': 'View Cached Manga',
      'refresh': 'Refresh',
      'logout_success': 'Logged out successfully',
      'added_to_download_list': 'Added to download list',
      'delete_confirm': 'Confirm Delete',
      'delete_confirm_message': 'Are you sure you want to delete this?',
      'delete_success': 'Deleted successfully',
      'delete': 'Delete',
      'username_hint': 'Username (5-15 characters)',
      'password_hint': 'Password (6-15 characters)',
      'username_length_error': 'Username must be 5-15 characters',
      'password_length_error': 'Password must be 6-15 characters',
      'login_success': 'Login successful',
      'logout_confirm': 'Confirm Logout',
      'logout_confirm_message': 'Are you sure you want to logout?',
      'updated_at': 'Updated: ',
      'change_avatar': 'Change Avatar',
      'default_avatar': 'Default',
      'lock_orientation': 'Lock Screen Orientation',
      'orientation_auto': 'Auto',
      'orientation_portrait': 'Portrait',
      'orientation_landscape': 'Landscape',
      'switching_to_next_chapter': 'Switching to next chapter...',
      'switching_to_previous_chapter': 'Switching to previous chapter...',
      'batch_download': 'Batch Download',
      'select_all': 'Select All',
      'deselect_all': 'Deselect All',
      'download_selected': 'Download Selected',
      'selected_count': 'Selected: ',
      'cancel_selection': 'Cancel',
      'preparing': 'Preparing...',
      'retry': 'Retry',
      'batch_delete': 'Batch Delete',
      'delete_selected': 'Delete Selected',
      'ascending': 'Ascending',
      'descending': 'Descending',
      'loading': 'Loading...',
      'minutes_ago': 'm ago',
      'hours_ago': 'h ago',
      'days_ago': 'd ago',
      'weeks_ago': 'w ago',
    },
    'zh': {
      'app_title': '漫画应用',
      'home': '首页',
      'library': '书库',
      'settings': '设置',
      'search_hint': '搜索漫画...',
      'popular_updates': '热门更新',
      'new_releases': '最新发布',
      'recommended': '推荐',
      'no_manga_found': '未找到漫画',
      'error': '错误',
      'login': '登录',
      'register': '注册',
      'username': '用户名',
      'email': '邮箱',
      'password': '密码',
      'dont_have_account': '还没有账号？',
      'already_have_account': '已有账号？',
      'favorites': '收藏',
      'downloads': '下载',
      'dark_mode': '夜间模式',
      'language': '语言',
      'select_language': '选择语言',
      'logout': '退出登录',
      'manga_details': '漫画详情',
      'chapters': '章节',
      'description': '简介',
      'no_description': '暂无简介',
      'completed': '已完结',
      'ongoing': '连载中',
      'start_reading': '开始阅读',
      'add_to_favorites': '添加收藏',
      'remove_from_favorites': '取消收藏',
      'download': '下载',
      'related_manga': '相关漫画',
      'chapter': '#',
      'reading_mode': '阅读模式',
      'auto': '自动',
      'vertical': '垂直',
      'horizontal_rtl': '从右到左',
      'horizontal_ltr': '从左到右',
      'webtoon': '条漫',
      'grayscale': '黑白模式',
      'crop_borders': '裁剪边框',
      'low_quality': '低画质',
      'background_color': '背景颜色',
      'skip_duplicates': '跳过重复章节',
      'save_image': '保存图片',
      'permission_denied': '权限被拒绝',
      'image_saved': '图片已保存',
      'save_failed': '保存失败',
      'download_started': '开始下载',
      'user_info': '用户信息',
      'no_email': '无邮箱',
      'active_downloads': '正在下载',
      'queued': '排队中',
      'downloading': '下载中',
      'no_background_download': '下载过程中请保持应用前台运行',
      'continue_reading': '继续阅读',
      'last_read_page': '上次阅读到第 ',
      'page_suffix': ' 页',
      'no_next_chapter': '没有下一章了',
      'no_previous_chapter': '没有上一章了',
      'theme': '主题',
      'light_mode': '浅色模式',
      'scale_type': '缩放模式',
      'contain': '包含',
      'cover_crop': '覆盖',
      'fit_width': '适应宽度',
      'fit_height': '适应高度',
      'aspect_ratio': '纵横比',
      'added_to_favorites': '已添加到收藏',
      'removed_from_favorites': '已取消收藏',
      'login_required': '需要登录',
      'login_required_message': '请登录后使用此功能',
      'announcement': '公告',
      'dont_show_again': '不再显示',
      'confirm': '确定',
      'filter': '筛选',
      'reset': '重置',
      'sort_by': '排序',
      'default_sort': '默认',
      'latest_update': '最近更新',
      'newest': '最新添加',
      'tags': '标签',
      'all': '全部',
      'no_tags_found': '暂无标签',
      'grid_columns': '每行显示数',
      'portrait': '竖屏',
      'landscape': '横屏',
      'cancel': '取消',
      'offline': '您已离线',
      'offline_hint': '仅能查看已缓存的内容',
      'view_cached_manga': '查看已缓存漫画',
      'refresh': '刷新',
      'logout_success': '已退出登录',
      'added_to_download_list': '已添加到下载列表',
      'delete_confirm': '确认删除',
      'delete_confirm_message': '确定要删除吗？',
      'delete_success': '删除成功',
      'delete': '删除',
      'username_hint': '用户名（5-15个字符）',
      'password_hint': '密码（6-15个字符）',
      'username_length_error': '用户名需要5-15个字符',
      'password_length_error': '密码需要6-15个字符',
      'login_success': '登录成功',
      'logout_confirm': '确认退出',
      'logout_confirm_message': '确定要退出登录吗？',
      'updated_at': '更新时间: ',
      'change_avatar': '更换头像',
      'default_avatar': '默认',
      'lock_orientation': '锁定屏幕方向',
      'orientation_auto': '自动',
      'orientation_portrait': '竖屏',
      'orientation_landscape': '横屏',
      'switching_to_next_chapter': '正在切换到下一章...',
      'switching_to_previous_chapter': '正在切换到上一章...',
      'batch_download': '批量下载',
      'select_all': '全选',
      'deselect_all': '取消全选',
      'download_selected': '下载所选',
      'selected_count': '已选择: ',
      'cancel_selection': '取消',
      'preparing': '准备中...',
      'retry': '重试',
      'batch_delete': '批量删除',
      'delete_selected': '删除所选',
      'ascending': '正序',
      'descending': '倒序',
      'loading': '加载中...',
      'minutes_ago': '分钟前',
      'hours_ago': '小时前',
      'days_ago': '天前',
      'weeks_ago': '周前',
    },
  };

  String get appTitle => _localizedValues[locale.languageCode]!['app_title']!;
  String get home => _localizedValues[locale.languageCode]!['home']!;
  String get library => _localizedValues[locale.languageCode]!['library']!;
  String get settings => _localizedValues[locale.languageCode]!['settings']!;
  String get searchHint =>
      _localizedValues[locale.languageCode]!['search_hint']!;
  String get popularUpdates =>
      _localizedValues[locale.languageCode]!['popular_updates']!;
  String get newReleases =>
      _localizedValues[locale.languageCode]!['new_releases']!;
  String get recommended =>
      _localizedValues[locale.languageCode]!['recommended']!;
  String get noMangaFound =>
      _localizedValues[locale.languageCode]!['no_manga_found']!;
  String get error => _localizedValues[locale.languageCode]!['error']!;
  String get login => _localizedValues[locale.languageCode]!['login']!;
  String get register => _localizedValues[locale.languageCode]!['register']!;
  String get username => _localizedValues[locale.languageCode]!['username']!;
  String get email => _localizedValues[locale.languageCode]!['email']!;
  String get password => _localizedValues[locale.languageCode]!['password']!;
  String get dontHaveAccount =>
      _localizedValues[locale.languageCode]!['dont_have_account']!;
  String get alreadyHaveAccount =>
      _localizedValues[locale.languageCode]!['already_have_account']!;
  String get favorites => _localizedValues[locale.languageCode]!['favorites']!;
  String get downloads => _localizedValues[locale.languageCode]!['downloads']!;
  String get darkMode => _localizedValues[locale.languageCode]!['dark_mode']!;
  String get language => _localizedValues[locale.languageCode]!['language']!;
  String get selectLanguage =>
      _localizedValues[locale.languageCode]!['select_language']!;
  String get logout => _localizedValues[locale.languageCode]!['logout']!;
  String get mangaDetails =>
      _localizedValues[locale.languageCode]!['manga_details']!;
  String get chapters => _localizedValues[locale.languageCode]!['chapters']!;
  String get description =>
      _localizedValues[locale.languageCode]!['description']!;
  String get noDescription =>
      _localizedValues[locale.languageCode]!['no_description']!;
  String get completed => _localizedValues[locale.languageCode]!['completed']!;
  String get ongoing => _localizedValues[locale.languageCode]!['ongoing']!;
  String get startReading =>
      _localizedValues[locale.languageCode]!['start_reading']!;
  String get addToFavorites =>
      _localizedValues[locale.languageCode]!['add_to_favorites']!;
  String get removeFromFavorites =>
      _localizedValues[locale.languageCode]!['remove_from_favorites']!;
  String get download => _localizedValues[locale.languageCode]!['download']!;
  String get relatedManga =>
      _localizedValues[locale.languageCode]!['related_manga']!;
  String get chapter => _localizedValues[locale.languageCode]!['chapter']!;
  String get readingMode =>
      _localizedValues[locale.languageCode]!['reading_mode']!;
  String get auto => _localizedValues[locale.languageCode]!['auto']!;
  String get vertical => _localizedValues[locale.languageCode]!['vertical']!;
  String get horizontalRtl =>
      _localizedValues[locale.languageCode]!['horizontal_rtl']!;
  String get horizontalLtr =>
      _localizedValues[locale.languageCode]!['horizontal_ltr']!;
  String get webtoon => _localizedValues[locale.languageCode]!['webtoon']!;
  String get brightness =>
      _localizedValues[locale.languageCode]!['brightness']!;
  String get grayscale => _localizedValues[locale.languageCode]!['grayscale']!;
  String get cropBorders =>
      _localizedValues[locale.languageCode]!['crop_borders']!;
  String get lowQuality =>
      _localizedValues[locale.languageCode]!['low_quality']!;
  String get backgroundColor =>
      _localizedValues[locale.languageCode]!['background_color']!;
  String get skipDuplicates =>
      _localizedValues[locale.languageCode]!['skip_duplicates']!;
  String get saveImage => _localizedValues[locale.languageCode]!['save_image']!;
  String get permissionDenied =>
      _localizedValues[locale.languageCode]!['permission_denied']!;
  String get imageSaved =>
      _localizedValues[locale.languageCode]!['image_saved']!;
  String get saveFailed =>
      _localizedValues[locale.languageCode]!['save_failed']!;
  String get downloadStarted =>
      _localizedValues[locale.languageCode]!['download_started']!;
  String get userInfo => _localizedValues[locale.languageCode]!['user_info']!;
  String get noEmail => _localizedValues[locale.languageCode]!['no_email']!;
  String get activeDownloads =>
      _localizedValues[locale.languageCode]!['active_downloads']!;
  String get queued => _localizedValues[locale.languageCode]!['queued']!;
  String get downloading =>
      _localizedValues[locale.languageCode]!['downloading']!;
  String get noBackgroundDownload =>
      _localizedValues[locale.languageCode]!['no_background_download']!;
  String get continueReading =>
      _localizedValues[locale.languageCode]!['continue_reading']!;
  String get lastReadPage =>
      _localizedValues[locale.languageCode]!['last_read_page']!;
  String get pageSuffix =>
      _localizedValues[locale.languageCode]!['page_suffix']!;
  String get noNextChapter =>
      _localizedValues[locale.languageCode]!['no_next_chapter']!;
  String get noPreviousChapter =>
      _localizedValues[locale.languageCode]!['no_previous_chapter']!;
  String get theme => _localizedValues[locale.languageCode]!['theme']!;
  String get lightMode => _localizedValues[locale.languageCode]!['light_mode']!;
  String get scaleType => _localizedValues[locale.languageCode]!['scale_type']!;
  String get contain => _localizedValues[locale.languageCode]!['contain']!;
  String get coverCrop => _localizedValues[locale.languageCode]!['cover_crop']!;
  String get fitWidth => _localizedValues[locale.languageCode]!['fit_width']!;
  String get fitHeight => _localizedValues[locale.languageCode]!['fit_height']!;
  String get aspectRatio =>
      _localizedValues[locale.languageCode]!['aspect_ratio']!;
  String get addedToFavorites =>
      _localizedValues[locale.languageCode]!['added_to_favorites']!;
  String get removedFromFavorites =>
      _localizedValues[locale.languageCode]!['removed_from_favorites']!;
  String get loginRequired =>
      _localizedValues[locale.languageCode]!['login_required']!;
  String get loginRequiredMessage =>
      _localizedValues[locale.languageCode]!['login_required_message']!;
  String get announcement =>
      _localizedValues[locale.languageCode]!['announcement']!;
  String get dontShowAgain =>
      _localizedValues[locale.languageCode]!['dont_show_again']!;
  String get confirm => _localizedValues[locale.languageCode]!['confirm']!;
  String get filter => _localizedValues[locale.languageCode]!['filter']!;
  String get reset => _localizedValues[locale.languageCode]!['reset']!;
  String get sortBy => _localizedValues[locale.languageCode]!['sort_by']!;
  String get defaultSort =>
      _localizedValues[locale.languageCode]!['default_sort']!;
  String get latestUpdate =>
      _localizedValues[locale.languageCode]!['latest_update']!;
  String get newest => _localizedValues[locale.languageCode]!['newest']!;
  String get tags => _localizedValues[locale.languageCode]!['tags']!;
  String get all => _localizedValues[locale.languageCode]!['all']!;
  String get noTagsFound =>
      _localizedValues[locale.languageCode]!['no_tags_found']!;
  String get gridColumns =>
      _localizedValues[locale.languageCode]!['grid_columns']!;
  String get portrait => _localizedValues[locale.languageCode]!['portrait']!;
  String get landscape => _localizedValues[locale.languageCode]!['landscape']!;
  String get cancel => _localizedValues[locale.languageCode]!['cancel']!;
  String get offline => _localizedValues[locale.languageCode]!['offline']!;
  String get offlineHint =>
      _localizedValues[locale.languageCode]!['offline_hint']!;
  String get viewCachedManga =>
      _localizedValues[locale.languageCode]!['view_cached_manga']!;
  String get refresh => _localizedValues[locale.languageCode]!['refresh']!;
  String get logoutSuccess =>
      _localizedValues[locale.languageCode]!['logout_success']!;
  String get addedToDownloadList =>
      _localizedValues[locale.languageCode]!['added_to_download_list']!;
  String get deleteConfirm =>
      _localizedValues[locale.languageCode]!['delete_confirm']!;
  String get deleteConfirmMessage =>
      _localizedValues[locale.languageCode]!['delete_confirm_message']!;
  String get deleteSuccess =>
      _localizedValues[locale.languageCode]!['delete_success']!;
  String get delete => _localizedValues[locale.languageCode]!['delete']!;
  String get usernameHint =>
      _localizedValues[locale.languageCode]!['username_hint']!;
  String get passwordHint =>
      _localizedValues[locale.languageCode]!['password_hint']!;
  String get usernameLengthError =>
      _localizedValues[locale.languageCode]!['username_length_error']!;
  String get passwordLengthError =>
      _localizedValues[locale.languageCode]!['password_length_error']!;
  String get loginSuccess =>
      _localizedValues[locale.languageCode]!['login_success']!;
  String get logoutConfirm =>
      _localizedValues[locale.languageCode]!['logout_confirm']!;
  String get logoutConfirmMessage =>
      _localizedValues[locale.languageCode]!['logout_confirm_message']!;
  String get updatedAt => _localizedValues[locale.languageCode]!['updated_at']!;
  String get changeAvatar =>
      _localizedValues[locale.languageCode]!['change_avatar']!;
  String get defaultAvatar =>
      _localizedValues[locale.languageCode]!['default_avatar']!;
  String get lockOrientation =>
      _localizedValues[locale.languageCode]!['lock_orientation']!;
  String get orientationAuto =>
      _localizedValues[locale.languageCode]!['orientation_auto']!;
  String get orientationPortrait =>
      _localizedValues[locale.languageCode]!['orientation_portrait']!;
  String get orientationLandscape =>
      _localizedValues[locale.languageCode]!['orientation_landscape']!;
  String get switchingToNextChapter =>
      _localizedValues[locale.languageCode]!['switching_to_next_chapter']!;
  String get switchingToPreviousChapter =>
      _localizedValues[locale.languageCode]!['switching_to_previous_chapter']!;
  String get batchDownload =>
      _localizedValues[locale.languageCode]!['batch_download']!;
  String get selectAll => _localizedValues[locale.languageCode]!['select_all']!;
  String get deselectAll =>
      _localizedValues[locale.languageCode]!['deselect_all']!;
  String get downloadSelected =>
      _localizedValues[locale.languageCode]!['download_selected']!;
  String get selectedCount =>
      _localizedValues[locale.languageCode]!['selected_count']!;
  String get cancelSelection =>
      _localizedValues[locale.languageCode]!['cancel_selection']!;
  String get preparing => _localizedValues[locale.languageCode]!['preparing']!;
  String get retry => _localizedValues[locale.languageCode]!['retry']!;
  String get batchDelete =>
      _localizedValues[locale.languageCode]!['batch_delete']!;
  String get deleteSelected =>
      _localizedValues[locale.languageCode]!['delete_selected']!;
  String get ascending =>
      _localizedValues[locale.languageCode]!['ascending']!;
  String get descending =>
      _localizedValues[locale.languageCode]!['descending']!;
  String get loading =>
      _localizedValues[locale.languageCode]!['loading']!;
  String get minutesAgo =>
      _localizedValues[locale.languageCode]!['minutes_ago']!;
  String get hoursAgo =>
      _localizedValues[locale.languageCode]!['hours_ago']!;
  String get daysAgo =>
      _localizedValues[locale.languageCode]!['days_ago']!;
  String get weeksAgo =>
      _localizedValues[locale.languageCode]!['weeks_ago']!;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['en', 'zh'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
