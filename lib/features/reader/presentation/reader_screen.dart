import 'dart:async';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:gal/gal.dart';
import 'package:path_provider/path_provider.dart';
import 'package:isar/isar.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import '../providers/reader_provider.dart';
import '../providers/reader_settings_provider.dart';
import '../../../core/network/models/chapter.dart';
import '../../../core/network/models/manga.dart';
import '../../../core/storage/local_storage.dart';
import '../../../core/storage/entities/manga_entity.dart';

import '../../manga_details/providers/manga_details_provider.dart';

import '../../../l10n/app_localizations.dart';
import '../../../../core/widgets/error_view.dart';

class ReaderScreen extends ConsumerStatefulWidget {
  final int mangaId;
  final int chapterId;

  const ReaderScreen({
    super.key,
    required this.mangaId,
    required this.chapterId,
  });

  @override
  ConsumerState<ReaderScreen> createState() => _ReaderScreenState();
}

class _ReaderScreenState extends ConsumerState<ReaderScreen> {
  bool _showControls = true;
  int _currentPage = 0;
  int _totalPages = 0;
  // Remember pages that should be rendered with fitWidth to avoid tall-page squish.
  final Map<String, bool> _fitWidthPages = {};
  // Controllers
  PageController? _pageController;
  final ItemScrollController _itemScrollController = ItemScrollController();
  final ItemPositionsListener _itemPositionsListener =
      ItemPositionsListener.create();
  // For webtoon zoom
  int _pointerCount = 0;
  int _lastGesturePointerCount = 0;
  double _currentScale = 1.0;
  double _baseScale = 1.0;
  Offset? _doubleTapDownPosition; // Position of double tap
  double _panOffsetX = 0; // Horizontal pan offset when zoomed
  Alignment _zoomAlignment =
      Alignment.center; // Dynamic alignment for zoom center
  bool _isPhysicsDisabled =
      false; // Disable list scrolling when zooming/pinching

  // Cache loaded image heights to avoid layout jump
  final Map<String, double> _imageHeights = {};
  double _averageImageHeight = 0;
  int _loadedImageCount = 0;

  // Track if modal is showing
  bool _isModalShowing = false;

  // For webtoon edge detection
  bool _isAtTop = true;
  bool _isAtBottom = false;
  bool _contentFitsScreen = false; // Content doesn't need scroll
  bool _isLastPageVisible = false; // Last page's bottom is visible
  bool _isFirstPageVisible =
      true; // First page's top is visible (default true for new chapter)
  bool _hasRestedAtTop = true; // User has settled at top, next swipe can switch
  bool _hasRestedAtBottom =
      false; // User has settled at bottom, next swipe can switch
  double _dragStartY = 0;
  double _accumulatedDrag = 0;
  bool _isDraggingAtEdge = false;

  Timer? _timeTimer;
  String _currentTime = '';
  // Removed auto detection - default is webtoon mode

  // For edge swipe chapter navigation
  bool _isAtFirstPage = false;
  bool _isAtLastPage = false;
  bool _canNavigatePrevious = false;
  bool _canNavigateNext = false;

  @override
  void didUpdateWidget(ReaderScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.chapterId != widget.chapterId) {
      _fitWidthPages.clear();
      _imageHeights.clear();
      _averageImageHeight = 0;
      _loadedImageCount = 0;
      // Reset edge resting flags for new chapter
      _hasRestedAtTop = true; // Start at top, so top is already "rested"
      _hasRestedAtBottom = false; // Must scroll to bottom first
      _isAtTop = true;
      _isAtBottom = false;
      // Reset zoom for new chapter
      _currentScale = 1.0;
      _panOffsetX = 0;
      _zoomAlignment = Alignment.center;
      _loadHistory();
    }
  }

  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    _updateTime();
    _timeTimer = Timer.periodic(const Duration(seconds: 30), (timer) {
      _updateTime();
    });
    _itemPositionsListener.itemPositions.addListener(_onWebtoonScroll);
    _loadHistory(); // Load history first
  }

  Future<void> _loadHistory() async {
    try {
      final isar = await ref.read(isarProvider);
      final manga = await isar.mangaEntitys
          .filter()
          .mangaIdEqualTo(widget.mangaId)
          .findFirst();

      if (manga != null) {
        // Load reader settings for this manga
        if (manga.readerMode != null) {
          try {
            final mode = ReaderMode.values.firstWhere(
              (m) => m.toString().split('.').last == manga.readerMode,
              orElse: () => ReaderMode.webtoon,
            );
            ref.read(readerSettingsProvider.notifier).setMode(mode);
          } catch (e) {
            debugPrint('Failed to parse readerMode: $e');
          }
        }
        if (manga.lastReadChapterId == widget.chapterId) {
          final savedPage = manga.lastReadPageIndex ?? 0;
          if (mounted) {
            setState(() {
              _currentPage = savedPage;
            });
            // If controllers are already attached (unlikely in initState but possible in some lifecycles), jump
            if (_pageController != null && _pageController!.hasClients) {
              _pageController!.jumpToPage(savedPage);
            }
            // Note: Webtoon scroll controller jump logic is tricky without height,
            // skipping exact restore for Webtoon for now or relies on rough scroll if implemented later.
          }
        } else {
          // New chapter, start from 0
          _updateHistory(); // Save initial state for new chapter
        }
      } else {
        // New manga, start from 0
        _updateHistory(); // Save initial state for new manga
      }
    } catch (e) {
      debugPrint('Failed to load history: $e');
    }
  }

  Future<void> _updateHistory() async {
    try {
      final isar = await ref.read(isarProvider);
      final settings = ref.read(readerSettingsProvider);
      await isar.writeTxn(() async {
        final manga = await isar.mangaEntitys
            .filter()
            .mangaIdEqualTo(widget.mangaId)
            .findFirst();
        if (manga != null) {
          manga.lastReadChapterId = widget.chapterId;
          manga.lastReadPageIndex = _currentPage;
          manga.lastReadAt = DateTime.now();
          // Save reader settings
          manga.readerMode = settings.mode.toString().split('.').last;
          await isar.mangaEntitys.put(manga);
        } else {
          final newManga = MangaEntity()
            ..mangaId = widget.mangaId
            ..title = "Unknown"
            ..lastReadChapterId = widget.chapterId
            ..lastReadPageIndex = _currentPage
            ..lastReadAt = DateTime.now()
            ..readerMode = settings.mode.toString().split('.').last;
          await isar.mangaEntitys.put(newManga);
        }
      });
    } catch (e) {
      debugPrint('Failed to update history: $e');
    }
  }

  void _updateTime() {
    final now = DateTime.now();
    final formatted = DateFormat('HH:mm').format(now);
    if (mounted && _currentTime != formatted) {
      setState(() {
        _currentTime = formatted;
      });
    }
  }

  @override
  void dispose() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    _timeTimer?.cancel();
    _pageController?.dispose();
    _itemPositionsListener.itemPositions.removeListener(_onWebtoonScroll);
    super.dispose();
  }

  void _onWebtoonScroll() {
    final positions = _itemPositionsListener.itemPositions.value;
    if (positions.isEmpty) return;

    final sorted = positions.toList()
      ..sort((a, b) => a.index.compareTo(b.index));

    // Find the item that should be considered "current"
    // If the last page is visible at all, consider it as the current page
    int bestIndex = sorted.first.index;
    double bestScore = -1;

    for (final pos in sorted) {
      // Calculate visible portion of this item
      final visibleStart = pos.itemLeadingEdge.clamp(0.0, 1.0);
      final visibleEnd = pos.itemTrailingEdge.clamp(0.0, 1.0);
      final visiblePortion = visibleEnd - visibleStart;

      double score = visiblePortion;

      // Bonus: if item's top is at or past the center of the screen
      if (pos.itemLeadingEdge <= 0.5) {
        score += 0.3;
      }

      // If it's the last page and it's visible at all, heavily prioritize showing it
      if (_totalPages > 0 &&
          pos.index == _totalPages - 1 &&
          visiblePortion > 0.05) {
        score += 2.0;
      }

      if (score > bestScore) {
        bestScore = score;
        bestIndex = pos.index;
      }
    }

    if (bestIndex != _currentPage) {
      _onPageChanged(bestIndex);
    }

    // Check if first page's top is visible on screen
    final firstPagePosition = positions.where((p) => p.index == 0).firstOrNull;
    if (firstPagePosition != null) {
      // itemLeadingEdge >= 0.0 means the top of the item is at or below the viewport top
      _isFirstPageVisible = firstPagePosition.itemLeadingEdge >= 0.0;
    } else {
      _isFirstPageVisible = false;
    }

    // Check if last page's bottom is visible on screen
    if (_totalPages > 0) {
      final lastPageIndex = _totalPages - 1;
      final lastPagePosition =
          positions.where((p) => p.index == lastPageIndex).firstOrNull;
      if (lastPagePosition != null) {
        // itemTrailingEdge <= 1.0 means the bottom of the item is at or above the viewport bottom
        _isLastPageVisible = lastPagePosition.itemTrailingEdge <= 1.0;
      } else {
        _isLastPageVisible = false;
      }
    }
  }

  void _toggleControls() {
    // Don't toggle if modal is showing
    if (_isModalShowing) return;

    setState(() {
      _showControls = !_showControls;
    });
  }

  void _onPageChanged(int index) {
    setState(() {
      _currentPage = index;
      _isAtFirstPage = index == 0;
      _isAtLastPage = _totalPages > 0 && index == _totalPages - 1;
    });
    _updateHistory(); // Update history on page turn
  }

  /// Handle over-scroll at edges to switch chapters
  void _handleEdgeOverscroll(bool isForward) {
    if (isForward && _isAtLastPage && !_canNavigateNext) {
      _canNavigateNext = true;
      final l10n = AppLocalizations.of(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.switchingToNextChapter),
          duration: const Duration(milliseconds: 800),
          behavior: SnackBarBehavior.floating,
        ),
      );
      Future.delayed(const Duration(milliseconds: 300), () {
        if (mounted) {
          _navigateToChapter(1);
          _canNavigateNext = false;
        }
      });
    } else if (!isForward && _isAtFirstPage && !_canNavigatePrevious) {
      _canNavigatePrevious = true;
      final l10n = AppLocalizations.of(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.switchingToPreviousChapter),
          duration: const Duration(milliseconds: 800),
          behavior: SnackBarBehavior.floating,
        ),
      );
      Future.delayed(const Duration(milliseconds: 300), () {
        if (mounted) {
          _navigateToChapter(-1);
          _canNavigatePrevious = false;
        }
      });
    }
  }

  Future<void> _saveImage(String url, AppLocalizations l10n) async {
    try {
      if (url.startsWith('http')) {
        final tempDir = await getTemporaryDirectory();
        final ext = url.split('.').last.split('?').first;
        final extension = (ext.length > 4 || ext.isEmpty) ? 'jpg' : ext;
        final fileName =
            'manga_${DateTime.now().millisecondsSinceEpoch}.$extension';
        final savePath = '${tempDir.path}/$fileName';

        await Dio().download(url, savePath);
        await Gal.putImage(savePath);

        try {
          await File(savePath).delete();
        } catch (_) {}
      } else {
        await Gal.putImage(url);
      }

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.imageSaved)),
      );
    } on GalException catch (e) {
      if (!mounted) return;
      if (e.type == GalExceptionType.accessDenied) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.permissionDenied)),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${l10n.saveFailed}: ${e.type}')),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${l10n.error}: $e')),
      );
    }
  }

  void _showSaveDialog(String url, AppLocalizations l10n) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.saveImage),
        content: Text('${l10n.saveImage}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _saveImage(url, l10n);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _navigateToChapter(int offset) {
    final chaptersAsync = ref.read(mangaChaptersProvider(widget.mangaId));

    chaptersAsync.whenData((chapters) {
      if (chapters.isEmpty) return;

      final currentIndex = chapters.indexWhere((c) => c.id == widget.chapterId);
      if (currentIndex == -1) return;

      bool isDescending = false;
      if (chapters.length > 1) {
        isDescending =
            chapters.first.chapterNumber > chapters.last.chapterNumber;
      }

      int indexChange = 0;
      if (isDescending) {
        indexChange = -offset;
      } else {
        indexChange = offset;
      }

      int nextIndex = currentIndex + indexChange;
      final settings = ref.read(readerSettingsProvider);

      if (settings.skipDuplicates) {
        final currentChapter = chapters[currentIndex];
        final step = indexChange.sign;
        if (step != 0) {
          int tempIndex = currentIndex + step;
          while (tempIndex >= 0 && tempIndex < chapters.length) {
            final targetChapter = chapters[tempIndex];
            if (targetChapter.chapterNumber != currentChapter.chapterNumber) {
              nextIndex = tempIndex;
              break;
            }
            tempIndex += step;
          }
        }
      }

      if (nextIndex >= 0 && nextIndex < chapters.length) {
        final nextChapter = chapters[nextIndex];
        context.pushReplacement('/read/${widget.mangaId}/${nextChapter.id}');
      } else {
        final l10n = AppLocalizations.of(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(
                  offset > 0 ? l10n.noNextChapter : l10n.noPreviousChapter)),
        );
      }
    });
  }

  void _showBrightnessPopup(BuildContext context) {
    showDialog(
      context: context,
      barrierColor: Colors.transparent,
      builder: (context) => Dialog(
        backgroundColor: Colors.black87,
        insetPadding: EdgeInsets.only(top: 60, right: 16, left: 16),
        alignment: Alignment.topCenter,
        child: Container(
          padding: const EdgeInsets.all(16),
          width: 200,
          height: 80,
          child: Row(
            children: [
              const Icon(Icons.brightness_6, color: Colors.white),
              Expanded(
                child: Consumer(builder: (context, ref, _) {
                  final brightness =
                      ref.watch(readerSettingsProvider).brightness;
                  return Slider(
                    value: brightness,
                    onChanged: (val) => ref
                        .read(readerSettingsProvider.notifier)
                        .setBrightness(val),
                    min: 0.1,
                    max: 1.0,
                    activeColor: Colors.white,
                    inactiveColor: Colors.grey,
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final chapterAsync = ref.watch(chapterDetailsProvider(widget.chapterId));
    final mangaAsync = ref.watch(mangaDetailsProvider(widget.mangaId));
    final settings = ref.watch(readerSettingsProvider);

    return Scaffold(
      backgroundColor: Color(settings.backgroundColor),
      body: Stack(
        children: [
          ColorFiltered(
            colorFilter: settings.grayScale
                ? const ColorFilter.mode(Colors.grey, BlendMode.saturation)
                : const ColorFilter.mode(
                    Colors.transparent, BlendMode.saturation),
            child: chapterAsync.when(
              data: (chapter) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (mounted &&
                      _totalPages != (chapter.pageUrls?.length ?? 0)) {
                    setState(() {
                      _totalPages = chapter.pageUrls?.length ?? 0;
                    });
                  }
                });
                return _buildReader(chapter, settings, mangaAsync.valueOrNull);
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(
                child: ColoredBox(
                  color: Colors.black54, // Background for readability
                  child: ErrorView(
                    message: 'Error: $e',
                    onRetry: () =>
                        ref.refresh(chapterDetailsProvider(widget.chapterId)),
                  ),
                ),
              ),
            ),
          ),
          IgnorePointer(
            child: Container(
              color: Colors.black.withValues(alpha: 1.0 - settings.brightness),
            ),
          ),
          if (_showControls)
            _buildAppBar(context, chapterAsync.valueOrNull, l10n),
          if (_showControls) _buildBottomBar(context, ref, l10n),
          if (!_showControls) ...[
            Positioned(
              top: 4,
              left: 8,
              child: SafeArea(
                child: Text(
                  '${_totalPages > 0 ? ((_currentPage + 1) / _totalPages * 100).toInt() : 0}%   ${_currentPage + 1}/$_totalPages',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    shadows: [Shadow(offset: Offset(1, 1), blurRadius: 2)],
                  ),
                ),
              ),
            ),
            Positioned(
              top: 4,
              right: 8,
              child: SafeArea(
                child: Text(
                  _currentTime,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    shadows: [Shadow(offset: Offset(1, 1), blurRadius: 2)],
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildReader(
      Chapter chapter, ReaderSettingsState settings, Manga? manga) {
    final pages = chapter.pageUrls ?? [];
    if (pages.isEmpty)
      return const Center(
          child: Text('No pages', style: TextStyle(color: Colors.white)));

    bool isWebtoonManga = false;
    if (manga != null && manga.tags != null) {
      final tags = manga.tags!.map((e) => e.toLowerCase()).toList();
      if (tags.contains('webtoon') ||
          tags.contains('条漫') ||
          tags.contains('manhwa')) {
        isWebtoonManga = true;
      }
    }

    // Vertical (Paged)
    final isVerticalPaged = settings.mode == ReaderMode.vertical;
    // Webtoon (Continuous)
    final isWebtoon = settings.mode == ReaderMode.webtoon;
    // Horizontal (Paged)
    final isHorizontal = settings.mode == ReaderMode.horizontalLtr ||
        settings.mode == ReaderMode.horizontalRtl;
    final isRtl = settings.mode == ReaderMode.horizontalRtl;

    if (isWebtoon) {
      // Continuous Scroll with pinch zoom
      final screenWidth = MediaQuery.of(context).size.width;
      // Horizontal pan range only - vertical scrolling handled by list
      final maxPanX = screenWidth * (_currentScale - 1) / 2;

      return Listener(
        onPointerDown: (event) {
          _pointerCount++;
          // Disable scrolling only when 2+ fingers (pinching)
          if (_pointerCount >= 2) {
            setState(() {
              _isPhysicsDisabled = true;
            });
          }
          _dragStartY = event.position.dy;
          _accumulatedDrag = 0;
        },
        onPointerMove: (event) {
          // Keep scrolling disabled only when pinching
          if (_pointerCount >= 2 && !_isPhysicsDisabled) {
            setState(() {
              _isPhysicsDisabled = true;
            });
          }

          // Detect drag at edges when not zoomed
          if (_pointerCount == 1 && _currentScale <= 1.05) {
            final dragDelta = event.position.dy - _dragStartY;

            final canGoPrevious = _isAtTop ||
                _contentFitsScreen ||
                _isFirstPageVisible ||
                _currentPage == 0;
            final canGoNext = _isAtBottom ||
                _contentFitsScreen ||
                _isLastPageVisible ||
                (_totalPages > 0 && _currentPage == _totalPages - 1);

            if (canGoPrevious && dragDelta > 0 && _hasRestedAtTop) {
              _accumulatedDrag += (dragDelta - _accumulatedDrag).abs() * 0.15;
              if (_accumulatedDrag > 60 && !_isDraggingAtEdge) {
                _isDraggingAtEdge = true;
                _handleEdgeOverscroll(false);
              }
            } else if (canGoNext && dragDelta < 0 && _hasRestedAtBottom) {
              _accumulatedDrag +=
                  (dragDelta.abs() - _accumulatedDrag.abs()).abs() * 0.15;
              if (_accumulatedDrag > 60 && !_isDraggingAtEdge) {
                _isDraggingAtEdge = true;
                _handleEdgeOverscroll(true);
              }
            }
          }
          // Handle horizontal pan when zoomed with 1 finger
          // Vertical scrolling still handled by list for cross-page navigation
          else if (_pointerCount == 1 && _currentScale > 1.05) {
            final deltaX = event.localDelta.dx;
            setState(() {
              _panOffsetX = (_panOffsetX + deltaX).clamp(-maxPanX, maxPanX);
            });
          }
        },
        onPointerUp: (event) {
          _pointerCount = (_pointerCount - 1).clamp(0, 10);
          // Re-enable scrolling when back to 1 finger or less
          if (_pointerCount < 2) {
            setState(() {
              _isPhysicsDisabled = false;
            });
          }
          _isDraggingAtEdge = false;
          _accumulatedDrag = 0;
        },
        onPointerCancel: (event) {
          _pointerCount = (_pointerCount - 1).clamp(0, 10);
          if (_pointerCount < 2) {
            setState(() {
              _isPhysicsDisabled = false;
            });
          }
          _isDraggingAtEdge = false;
          _accumulatedDrag = 0;
        },
        child: GestureDetector(
          onTap: _toggleControls,
          onDoubleTapDown: (details) {
            _doubleTapDownPosition = details.globalPosition;
          },
          onDoubleTap: () {
            // Double tap to toggle zoom
            setState(() {
              if (_currentScale > 1.0) {
                _currentScale = 1.0;
                _panOffsetX = 0;
                _zoomAlignment = Alignment.center;
                _isPhysicsDisabled = false;
              } else {
                _currentScale = 2.0;
                _isPhysicsDisabled = false;

                // Set zoom alignment to tap position
                if (_doubleTapDownPosition != null) {
                  final screenWidth = MediaQuery.of(context).size.width;
                  final screenHeight = MediaQuery.of(context).size.height;
                  final tapX = _doubleTapDownPosition!.dx;
                  final tapY = _doubleTapDownPosition!.dy;

                  // Convert screen coordinates to alignment (-1 to 1)
                  final alignX = (tapX / screenWidth) * 2 - 1;
                  final alignY = (tapY / screenHeight) * 2 - 1;
                  _zoomAlignment = Alignment(
                      alignX.clamp(-1.0, 1.0), alignY.clamp(-1.0, 1.0));
                  _panOffsetX =
                      0; // Reset pan since alignment handles centering
                }
              }
            });
          },
          onScaleStart: (details) {
            _lastGesturePointerCount = details.pointerCount;
            _baseScale = _currentScale;

            // Only set alignment when starting a new pinch zoom (2+ fingers)
            // Don't change alignment for single finger gestures
            if (details.pointerCount >= 2) {
              final screenWidth = MediaQuery.of(context).size.width;
              final screenHeight = MediaQuery.of(context).size.height;
              final alignX = (details.focalPoint.dx / screenWidth) * 2 - 1;
              final alignY = (details.focalPoint.dy / screenHeight) * 2 - 1;
              _zoomAlignment =
                  Alignment(alignX.clamp(-1.0, 1.0), alignY.clamp(-1.0, 1.0));
            }
          },
          onScaleUpdate: (details) {
            final currentPointerCount = details.pointerCount;

            // Handle pointer count changes gracefully
            if (currentPointerCount != _lastGesturePointerCount) {
              _lastGesturePointerCount = currentPointerCount;

              // Only update alignment when switching to 2+ fingers
              if (currentPointerCount >= 2) {
                final screenWidth = MediaQuery.of(context).size.width;
                final screenHeight = MediaQuery.of(context).size.height;
                final alignX = (details.focalPoint.dx / screenWidth) * 2 - 1;
                final alignY = (details.focalPoint.dy / screenHeight) * 2 - 1;
                _zoomAlignment =
                    Alignment(alignX.clamp(-1.0, 1.0), alignY.clamp(-1.0, 1.0));
              }

              // Re-base scale calculation
              if (details.scale > 0) {
                _baseScale = _currentScale / details.scale;
              }
              return;
            }

            if (currentPointerCount >= 2) {
              // Pinch zoom with 2+ fingers
              final newScale = (_baseScale * details.scale).clamp(1.0, 4.0);

              // Keep alignment fixed during zoom - don't update it
              // This prevents jitter when fingers move slightly

              setState(() {
                _currentScale = newScale;
                if (_currentScale <= 1.05) {
                  _panOffsetX = 0;
                }
              });
            }
            // Single finger pan is handled by Listener to avoid conflict
          },
          onScaleEnd: (details) {
            if (_currentScale < 1.1) {
              setState(() {
                _currentScale = 1.0;
                _panOffsetX = 0;
                _zoomAlignment = Alignment.center;
                _isPhysicsDisabled = false;
              });
            }
          },
          child: NotificationListener<ScrollNotification>(
            onNotification: (notification) {
              if (notification is ScrollUpdateNotification) {
                final metrics = notification.metrics;
                final wasAtTop = _isAtTop;
                final wasAtBottom = _isAtBottom;
                _isAtTop = metrics.pixels <= metrics.minScrollExtent + 1;
                _isAtBottom = metrics.pixels >= metrics.maxScrollExtent - 1;
                _contentFitsScreen =
                    metrics.maxScrollExtent <= metrics.minScrollExtent;
                if (wasAtTop && !_isAtTop) _hasRestedAtTop = false;
                if (wasAtBottom && !_isAtBottom) _hasRestedAtBottom = false;
              } else if (notification is ScrollMetricsNotification) {
                final metrics = notification.metrics;
                _contentFitsScreen =
                    metrics.maxScrollExtent <= metrics.minScrollExtent;
                if (_contentFitsScreen) {
                  _isAtTop = true;
                  _isAtBottom = true;
                  _hasRestedAtTop = true;
                  _hasRestedAtBottom = true;
                }
              } else if (notification is ScrollStartNotification) {
                final metrics = notification.metrics;
                if (metrics.pixels <= metrics.minScrollExtent + 1) {
                  _isAtTop = true;
                  _isFirstPageVisible = true;
                }
                if (metrics.pixels >= metrics.maxScrollExtent - 1) {
                  _isAtBottom = true;
                }
              } else if (notification is OverscrollNotification) {
                if (_currentScale <= 1.05 && !_isDraggingAtEdge) {
                  if (notification.overscroll < -20 && _hasRestedAtTop) {
                    _isDraggingAtEdge = true;
                    _handleEdgeOverscroll(false);
                  } else if (notification.overscroll > 20 &&
                      _hasRestedAtBottom) {
                    _isDraggingAtEdge = true;
                    _handleEdgeOverscroll(true);
                  }
                }
              } else if (notification is ScrollEndNotification) {
                _isDraggingAtEdge = false;
                final metrics = notification.metrics;
                if (metrics.pixels <= metrics.minScrollExtent + 1) {
                  _hasRestedAtTop = true;
                }
                if (metrics.pixels >= metrics.maxScrollExtent - 1) {
                  _hasRestedAtBottom = true;
                }
              }
              return false;
            },
            child: Transform.scale(
              scale: _currentScale,
              alignment: _zoomAlignment,
              child: Transform.translate(
                offset: Offset(_panOffsetX, 0),
                child: ScrollablePositionedList.builder(
                  itemScrollController: _itemScrollController,
                  itemPositionsListener: _itemPositionsListener,
                  initialScrollIndex: _currentPage,
                  padding: EdgeInsets.zero,
                  // Keep list scrollable for vertical, Transform handles horizontal pan
                  // Disable scroll physics when zooming/pinching to allow gesture detector to work
                  physics: _isPhysicsDisabled
                      ? const NeverScrollableScrollPhysics()
                      : const BouncingScrollPhysics(),
                  itemCount: pages.length,
                  itemBuilder: (context, index) =>
                      _buildImage(pages[index], settings, isWebtoon: true),
                ),
              ),
            ),
          ),
        ),
      );
    } else {
      // Paged (Vertical or Horizontal)
      if (_pageController == null) {
        _pageController = PageController(initialPage: _currentPage);
      }

      // Determine if we need to reverse the PageView
      // RTL mode (从右到左): User expects swipe LEFT to go to NEXT page - use reverse: false
      // LTR mode (从左到右): User expects swipe RIGHT to go to NEXT page - use reverse: true
      final shouldReverse =
          isHorizontal && !isRtl; // Reverse for LTR, not for RTL

      return GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _toggleControls,
        child: NotificationListener<ScrollNotification>(
          onNotification: (notification) {
            if (notification is OverscrollNotification) {
              // For LTR mode (shouldReverse=true), overscroll signs are inverted
              if (shouldReverse) {
                if (notification.overscroll < -10 && _isAtLastPage) {
                  _handleEdgeOverscroll(true); // Forward (next chapter)
                } else if (notification.overscroll > 10 && _isAtFirstPage) {
                  _handleEdgeOverscroll(false); // Backward (previous chapter)
                }
              } else {
                if (notification.overscroll > 10 && _isAtLastPage) {
                  _handleEdgeOverscroll(true); // Forward (next chapter)
                } else if (notification.overscroll < -10 && _isAtFirstPage) {
                  _handleEdgeOverscroll(false); // Backward (previous chapter)
                }
              }
            }
            return false;
          },
          child: PageView.builder(
            controller: _pageController,
            scrollDirection: isVerticalPaged ? Axis.vertical : Axis.horizontal,
            reverse: shouldReverse,
            itemCount: pages.length,
            onPageChanged: _onPageChanged,
            itemBuilder: (context, index) =>
                _buildImage(pages[index], settings),
          ),
        ),
      );
    }
  }

  Widget _buildImage(String url, ReaderSettingsState settings,
      {bool isWebtoon = false}) {
    final l10n = AppLocalizations.of(context);
    final bool isLocal = !url.startsWith('http');
    final bool forceFitWidth = _fitWidthPages[url] ?? false;
    BoxFit fit;
    if (isWebtoon || forceFitWidth) {
      fit = BoxFit.fitWidth;
    } else {
      switch (settings.scaleType) {
        case ScaleType.contain:
          fit = BoxFit.contain;
          break;
        case ScaleType.cover:
          fit = BoxFit.cover;
          break;
        case ScaleType.fitWidth:
          fit = BoxFit.fitWidth;
          break;
        case ScaleType.fitHeight:
          fit = BoxFit.fitHeight;
          break;
      }
    }

    // For low quality mode only - limit decoded width to save memory
    final screenWidth = MediaQuery.of(context).size.width.toInt();
    final int? cacheWidthValue = settings.lowQualityMode ? screenWidth : null;

    final gestureConfig = (ExtendedImageState state) {
      double initialScale = 1.0;
      if (state.extendedImageLoadState == LoadState.completed) {
        final image = state.extendedImageInfo?.image;
        if (image != null) {
          final ratio = image.height / image.width;

          // For extremely tall images (ratio > 3), calculate a better initial scale
          // to prevent aspect ratio distortion
          if (ratio > 3.0) {
            // This image is very tall, ensure it displays correctly
            final screenSize = MediaQuery.of(context).size;
            final screenRatio = screenSize.height / screenSize.width;
            // Adjust initial scale to fit width properly
            initialScale = 1.0;
          }

          if (ratio > 1.6 && !forceFitWidth) {
            // Keep tall pages full-width even in paged mode to avoid aspect distortion.
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted && !(_fitWidthPages[url] ?? false)) {
                setState(() {
                  _fitWidthPages[url] = true;
                });
              }
            });
          }
        }
      }
      return GestureConfig(
        minScale: 0.9,
        animationMinScale: 0.7,
        maxScale: 3.0,
        animationMaxScale: 3.5,
        speed: 1.0,
        inertialSpeed: 100.0,
        initialScale: initialScale,
        inPageView: true,
      );
    };

    // Webtoon mode: no per-image zoom (zoom handled by Transform.scale on the whole layout)
    if (isWebtoon) {
      // Use a fixed placeholder height based on typical webtoon aspect ratio
      // This avoids recalculation and layout thrashing
      final placeholderHeight =
          _averageImageHeight > 0 ? _averageImageHeight : screenWidth * 1.5;

      Widget imageWidget;
      if (isLocal) {
        imageWidget = ExtendedImage.file(
          File(url),
          fit: BoxFit.fitWidth,
          mode: ExtendedImageMode.none,
          cacheWidth: cacheWidthValue,
          enableLoadState: true,
          loadStateChanged: (ExtendedImageState state) {
            switch (state.extendedImageLoadState) {
              case LoadState.loading:
                return SizedBox(
                  height: placeholderHeight,
                  child: const Center(child: CircularProgressIndicator()),
                );
              case LoadState.failed:
                return SizedBox(
                  height: placeholderHeight,
                  child: Center(
                    child: IconButton(
                      icon: const Icon(Icons.refresh, color: Colors.white),
                      onPressed: () => state.reLoadImage(),
                    ),
                  ),
                );
              case LoadState.completed:
                // Update average height for better placeholders
                final image = state.extendedImageInfo?.image;
                if (image != null && !_imageHeights.containsKey(url)) {
                  final actualHeight = screenWidth * image.height / image.width;
                  _imageHeights[url] = actualHeight;
                  _loadedImageCount++;
                  _averageImageHeight =
                      ((_averageImageHeight * (_loadedImageCount - 1)) +
                              actualHeight) /
                          _loadedImageCount;
                }
                return null; // Use default rendering
            }
          },
        );
      } else {
        imageWidget = ExtendedImage.network(
          url,
          fit: BoxFit.fitWidth,
          mode: ExtendedImageMode.none,
          cacheWidth: cacheWidthValue,
          cache: true,
          enableLoadState: true,
          loadStateChanged: (ExtendedImageState state) {
            switch (state.extendedImageLoadState) {
              case LoadState.loading:
                return SizedBox(
                  height: placeholderHeight,
                  child: const Center(child: CircularProgressIndicator()),
                );
              case LoadState.failed:
                return SizedBox(
                  height: placeholderHeight,
                  child: Center(
                    child: IconButton(
                      icon: const Icon(Icons.refresh, color: Colors.white),
                      onPressed: () => state.reLoadImage(),
                    ),
                  ),
                );
              case LoadState.completed:
                // Update average height for better placeholders
                final image = state.extendedImageInfo?.image;
                if (image != null && !_imageHeights.containsKey(url)) {
                  final actualHeight = screenWidth * image.height / image.width;
                  _imageHeights[url] = actualHeight;
                  _loadedImageCount++;
                  _averageImageHeight =
                      ((_averageImageHeight * (_loadedImageCount - 1)) +
                              actualHeight) /
                          _loadedImageCount;
                }
                return null; // Use default rendering
            }
          },
        );
      }

      return SizedBox(
        width: double.infinity,
        child: imageWidget,
      );
    }
    // Non-webtoon mode: allow zoom and use scaleType
    Widget imageWidget;
    if (isLocal) {
      imageWidget = ExtendedImage.file(
        File(url),
        fit: fit,
        mode: ExtendedImageMode.gesture,
        cacheWidth: cacheWidthValue,
        enableLoadState: true,
        initGestureConfigHandler: gestureConfig,
        loadStateChanged: (ExtendedImageState state) {
          switch (state.extendedImageLoadState) {
            case LoadState.loading:
              return const Center(child: CircularProgressIndicator());
            case LoadState.failed:
              return Center(
                child: IconButton(
                  icon: const Icon(Icons.refresh, color: Colors.white),
                  onPressed: () => state.reLoadImage(),
                ),
              );
            case LoadState.completed:
              return null; // Use default rendering
          }
        },
      );
    } else {
      imageWidget = ExtendedImage.network(
        url,
        fit: fit,
        mode: ExtendedImageMode.gesture,
        cacheWidth: cacheWidthValue,
        enableLoadState: true,
        cache: true,
        initGestureConfigHandler: gestureConfig,
        loadStateChanged: (ExtendedImageState state) {
          switch (state.extendedImageLoadState) {
            case LoadState.loading:
              return const Center(child: CircularProgressIndicator());
            case LoadState.failed:
              return Center(
                child: IconButton(
                  icon: const Icon(Icons.refresh, color: Colors.white),
                  onPressed: () => state.reLoadImage(),
                ),
              );
            case LoadState.completed:
              return null; // Use default rendering
          }
        },
      );
    }

    return imageWidget;
  }

  Widget _buildAppBar(
      BuildContext context, Chapter? chapter, AppLocalizations l10n) {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: AppBar(
        backgroundColor: Colors.black.withValues(alpha: 0.7),
        title: Text(chapter?.title ?? AppLocalizations.of(context).loading,
            style: const TextStyle(color: Colors.white)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => context.pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.brightness_6, color: Colors.white),
            onPressed: () => _showBrightnessPopup(context),
          ),
          IconButton(
            icon: const Icon(Icons.settings, color: Colors.white),
            onPressed: () {
              _showSettingsModal(context, l10n);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildBottomBar(
      BuildContext context, WidgetRef ref, AppLocalizations l10n) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        color: Colors.black.withValues(alpha: 0.7),
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (_totalPages > 0)
              Row(
                children: [
                  Text('${_currentPage + 1}',
                      style: const TextStyle(color: Colors.white)),
                  Expanded(
                    child: Slider(
                      value: _currentPage.toDouble(),
                      min: 0,
                      max: (_totalPages - 1).toDouble(),
                      divisions: _totalPages > 1 ? _totalPages - 1 : 1,
                      label: '${_currentPage + 1}',
                      activeColor: Theme.of(context).primaryColor,
                      inactiveColor: Colors.grey,
                      onChanged: (val) {
                        final page = val.toInt();
                        setState(() {
                          _currentPage = page;
                        });

                        final settings = ref.read(readerSettingsProvider);
                        final isWebtoon = settings.mode == ReaderMode.webtoon;

                        if (isWebtoon) {
                          // Always try to scroll in webtoon mode
                          try {
                            _itemScrollController.jumpTo(index: page);
                          } catch (e) {
                            debugPrint('Failed to scroll to page: $e');
                          }
                        } else {
                          if (_pageController != null &&
                              _pageController!.hasClients) {
                            _pageController!.jumpToPage(page);
                          }
                        }
                        _onPageChanged(page); // Manual change should also save
                      },
                    ),
                  ),
                  Text('$_totalPages',
                      style: const TextStyle(color: Colors.white)),
                ],
              ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: const Icon(Icons.skip_previous, color: Colors.white),
                  onPressed: () => _navigateToChapter(-1),
                ),
                IconButton(
                  icon: const Icon(Icons.skip_next, color: Colors.white),
                  onPressed: () => _navigateToChapter(1),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  void _showSettingsModal(BuildContext context, AppLocalizations l10n) {
    // Prevent toggleControls while modal is showing
    _isModalShowing = true;

    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF222222),
      isScrollControlled: true,
      isDismissible: false, // Disable tap on backdrop to close
      enableDrag: false, // Disable drag to close
      builder: (modalContext) {
        return Consumer(
          builder: (context, ref, _) {
            final settings = ref.watch(readerSettingsProvider);
            final notifier = ref.read(readerSettingsProvider.notifier);

            return Container(
              padding: const EdgeInsets.all(16),
              child: ListView(
                shrinkWrap: true,
                children: [
                  // Close button row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(l10n.settings,
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold)),
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.white),
                        onPressed: () => Navigator.pop(modalContext),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(l10n.readingMode,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold)),
                  Wrap(
                    spacing: 8,
                    children: ReaderMode.values.map((mode) {
                      String label;
                      switch (mode) {
                        case ReaderMode.vertical:
                          label = l10n.vertical;
                          break;
                        case ReaderMode.horizontalRtl:
                          label = l10n.horizontalRtl;
                          break;
                        case ReaderMode.horizontalLtr:
                          label = l10n.horizontalLtr;
                          break;
                        case ReaderMode.webtoon:
                          label = l10n.webtoon;
                          break;
                      }
                      return ChoiceChip(
                        label: Text(label),
                        selected: settings.mode == mode,
                        onSelected: (selected) {
                          if (selected) {
                            notifier.setMode(mode);
                            _updateHistory(); // Save settings when mode changes
                          }
                        },
                      );
                    }).toList(),
                  ),
                  const Divider(color: Colors.grey),
                  SwitchListTile(
                    title: Text(l10n.grayscale,
                        style: const TextStyle(color: Colors.white)),
                    value: settings.grayScale,
                    onChanged: (val) => notifier.setGrayScale(val),
                  ),
                  ListTile(
                    title: Text(l10n.scaleType,
                        style: const TextStyle(color: Colors.white)),
                    subtitle: Text(
                      settings.scaleType == ScaleType.contain
                          ? l10n.contain
                          : settings.scaleType == ScaleType.cover
                              ? l10n.coverCrop
                              : settings.scaleType == ScaleType.fitWidth
                                  ? l10n.fitWidth
                                  : l10n.fitHeight,
                      style: const TextStyle(color: Colors.grey),
                    ),
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) => SimpleDialog(
                          title: Text(l10n.scaleType),
                          children: ScaleType.values.map((type) {
                            return RadioListTile<ScaleType>(
                              title: Text(
                                type == ScaleType.contain
                                    ? l10n.contain
                                    : type == ScaleType.cover
                                        ? l10n.coverCrop
                                        : type == ScaleType.fitWidth
                                            ? l10n.fitWidth
                                            : l10n.fitHeight,
                              ),
                              value: type,
                              groupValue: settings.scaleType,
                              onChanged: (val) {
                                notifier.setScaleType(val!);
                                Navigator.pop(context);
                              },
                            );
                          }).toList(),
                        ),
                      );
                    },
                  ),
                  SwitchListTile(
                    title: Text(l10n.lowQuality,
                        style: const TextStyle(color: Colors.white)),
                    value: settings.lowQualityMode,
                    onChanged: (val) => notifier.setLowQualityMode(val),
                  ),
                  SwitchListTile(
                    title: Text(l10n.skipDuplicates,
                        style: const TextStyle(color: Colors.white)),
                    value: settings.skipDuplicates,
                    onChanged: (val) => notifier.setSkipDuplicates(val),
                  ),
                  const Divider(color: Colors.grey),
                  Text(l10n.backgroundColor,
                      style: const TextStyle(color: Colors.white)),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 12,
                    children: [
                      Colors.black,
                      Colors.white,
                      Colors.grey[900]!,
                      const Color(0xFFF4ECD8),
                    ].map((color) {
                      return GestureDetector(
                        onTap: () => notifier.setBackgroundColor(color.value),
                        child: Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: color,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.grey, width: 1),
                          ),
                          child: settings.backgroundColor == color.value
                              ? const Icon(Icons.check,
                                  color: Colors.green, size: 20)
                              : null,
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            );
          },
        );
      },
    ).then((_) {
      // Reset flag when modal is closed
      _isModalShowing = false;
    });
  }
}
