// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'announcement_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$announcementsHash() => r'25583b8a71831555f70b91b6a81d45f7f42bbdd3';

/// See also [announcements].
@ProviderFor(announcements)
final announcementsProvider =
    AutoDisposeFutureProvider<List<Announcement>>.internal(
  announcements,
  name: r'announcementsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$announcementsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef AnnouncementsRef = AutoDisposeFutureProviderRef<List<Announcement>>;
String _$dismissedAnnouncementsHash() =>
    r'51831aa206de5752afc6081100d17d2d1ad56004';

/// See also [DismissedAnnouncements].
@ProviderFor(DismissedAnnouncements)
final dismissedAnnouncementsProvider = AutoDisposeAsyncNotifierProvider<
    DismissedAnnouncements, Set<String>>.internal(
  DismissedAnnouncements.new,
  name: r'dismissedAnnouncementsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$dismissedAnnouncementsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$DismissedAnnouncements = AutoDisposeAsyncNotifier<Set<String>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
