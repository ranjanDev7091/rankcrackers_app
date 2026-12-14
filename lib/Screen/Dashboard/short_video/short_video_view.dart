import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import '../../../constants/rs_c.dart';
import '../../../widget/rs_t_i_b.dart';
import '../../../widget/styles/rs_style.dart';
import 'short_video_controller.dart';

class ShortVideoScreen extends GetView<ShortVideoController> {
  const ShortVideoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ShortVideoController());

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Obx(() {
            if (controller.isLoading.value) {
              return Center(
                child: CircularProgressIndicator(color: RSColor.cbtTeal),
              );
            }

            if (controller.videos.isEmpty) {
              return Center(
                child: RSText(
                  "No videos available",
                  style: TStyle.f16_M.styleWith(color: Colors.white),
                ),
              );
            }

            return PageView.builder(
              scrollDirection: Axis.vertical,
              itemCount: controller.videos.length,
              itemBuilder: (context, index) {
                return ShortVideoItem(index: index);
              },
            );
          }),

          Positioned(
            top: 50,
            left: 0,
            right: 0,
            child: SizedBox(
              height: 35,
              child: Obx(() {
                if (controller.isCategoryLoading.value) {
                  return const SizedBox();
                }
                final currentSelected = controller.selectedCategory.value;

                return ListView.builder(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: controller.categories.length + 1,
                  itemBuilder: (context, index) {
                    if (index == 0) {
                      bool isSelected = currentSelected == null;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: GestureDetector(
                          onTap: () {
                            controller.onCategorySelected(null);
                          },
                          child: _dynamicCategoryBadge("All", isSelected),
                        ),
                      );
                    }

                    // Baki Categories Logic
                    final category = controller.categories[index - 1];
                    bool isSelected = currentSelected != null &&
                        currentSelected.id.toString() == category.id.toString();

                    return Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: GestureDetector(
                        onTap: () {
                          controller.onCategorySelected(category);
                        },
                        child: _dynamicCategoryBadge(category.title, isSelected),
                      ),
                    );
                  },
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _dynamicCategoryBadge(String text, bool isSelected) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: isSelected ? Colors.white : Colors.black.withOpacity(0.5),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isSelected ? Colors.white : Colors.white.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Center(
        child: RSText(
          text,
          style: isSelected
              ? TStyle.f12_B.styleWith(color: Colors.black)
              : TStyle.f12_S.styleWith(color: Colors.white),
        ),
      ),
    );
  }
}


class ShortVideoItem extends StatefulWidget {
  final int index;

  const ShortVideoItem({
    super.key,
    required this.index,
  });

  @override
  State<ShortVideoItem> createState() => _ShortVideoItemState();
}

class _ShortVideoItemState extends State<ShortVideoItem> {
  VideoPlayerController? videoController;
  YoutubePlayerController? ytController;
  final ShortVideoController shortController = Get.find<ShortVideoController>();

  bool isYouTube = false;
  bool isInitialized = false;
  bool isBuffering = false;
  bool isPlayingState = false;

  @override
  void initState() {
    super.initState();

    final item = shortController.videos[widget.index];
    isYouTube = item.fileType == 'youtube';

    if (isYouTube && item.videoUrl.isNotEmpty) {
      final videoId = YoutubePlayer.convertUrlToId(item.videoUrl);
      if (videoId != null) {
        ytController = YoutubePlayerController(
          initialVideoId: videoId,
          flags: const YoutubePlayerFlags(
            autoPlay: true,
            loop: true,
            hideControls: true,
            mute: false,
            disableDragSeek: true,
            showLiveFullscreenButton: false,
          ),
        )..addListener(_youtubeListener);
      }
    } else if (!isYouTube && item.videoUrl.isNotEmpty) {
      videoController = VideoPlayerController.networkUrl(
        Uri.parse(item.videoUrl),
      )..initialize().then((_) {
        if (mounted) {
          setState(() {
            isInitialized = true;
          });
          videoController!.play();
          videoController!.setLooping(true);
        }
      });

      videoController!.addListener(_videoListener);
    }
  }

  void _youtubeListener() {
    if (!mounted || ytController == null) return;

    final isReady = ytController!.value.isReady;
    final buffering = ytController!.value.playerState == PlayerState.buffering;
    final playing = ytController!.value.isPlaying;

    if (isInitialized != isReady || isBuffering != buffering || isPlayingState != playing) {
      setState(() {
        isInitialized = isReady;
        isBuffering = buffering;
        isPlayingState = playing;
      });
    }
  }

  void _videoListener() {
    if (!mounted || videoController == null) return;

    final buffering = videoController!.value.isBuffering;
    final playing = videoController!.value.isPlaying;

    if (isBuffering != buffering || isPlayingState != playing) {
      setState(() {
        isBuffering = buffering;
        isPlayingState = playing;
      });
    }
  }

  @override
  void dispose() {
    ytController?.removeListener(_youtubeListener);
    videoController?.removeListener(_videoListener);
    videoController?.pause();
    videoController?.dispose();
    ytController?.dispose();
    super.dispose();
  }

  String _getThumbnail(dynamic item) {
    if (item.thumbnail != null && item.thumbnail.toString().isNotEmpty) {
      return item.thumbnail.toString();
    }
    if (isYouTube && item.videoUrl.isNotEmpty) {
      final videoId = YoutubePlayer.convertUrlToId(item.videoUrl);
      if (videoId != null) {
        return "https://img.youtube.com/vi/$videoId/hqdefault.jpg";
      }
    }
    return "";
  }

  @override
  Widget build(BuildContext context) {
    final item = shortController.videos[widget.index];
    final thumbnailUrl = _getThumbnail(item);

    final isVideoPlaying = isPlayingState;

    return GestureDetector(
      onTap: () {
        if (!isInitialized) return;

        if (isYouTube && ytController != null) {
          if (ytController!.value.isPlaying) {
            ytController!.pause();
          } else {
            ytController!.play();
          }
        } else if (videoController != null) {
          if (videoController!.value.isPlaying) {
            videoController!.pause();
          } else {
            videoController!.play();
          }
        }
      },
      child: Container(
        color: Colors.black,
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (!isInitialized && thumbnailUrl.isNotEmpty)
              Positioned.fill(
                child: Image.network(
                  thumbnailUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(color: Colors.black),
                ),
              ),

            Positioned.fill(
              child: AnimatedOpacity(
                opacity: isInitialized ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 400),
                child: isYouTube && ytController != null
                    ? IgnorePointer(
                  child: SizedBox.expand(
                    child: FittedBox(
                      fit: BoxFit.cover,
                      child: SizedBox(
                        width: Get.width,
                        height: Get.width / (16 / 9),
                        child: YoutubePlayer(
                          controller: ytController!,
                          showVideoProgressIndicator: false,
                        ),
                      ),
                    ),
                  ),
                )
                    : (!isYouTube &&
                    videoController != null &&
                    videoController!.value.isInitialized)
                    ? SizedBox.expand(
                  child: FittedBox(
                    fit: BoxFit.cover,
                    child: SizedBox(
                      width: videoController!.value.size.width,
                      height: videoController!.value.size.height,
                      child: VideoPlayer(videoController!),
                    ),
                  ),
                )
                    : const SizedBox.shrink(),
              ),
            ),

            Positioned.fill(
              child: IgnorePointer(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.black.withOpacity(.45),
                        Colors.transparent,
                        Colors.black.withOpacity(.65),
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      stops: const [0.0, 0.2, 0.8],
                    ),
                  ),
                ),
              ),
            ),

            if (!isInitialized || isBuffering)
              Center(
                child: SizedBox(
                  width: 36,
                  height: 36,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    color: RSColor.primary,
                  ),
                ),
              ),

            if (isInitialized && !isBuffering && !isVideoPlaying)
              const Center(
                child: Icon(
                  Icons.play_arrow_rounded,
                  color: Colors.white,
                  size: 85,
                ),
              ),

            Positioned(
              left: 16,
              right: 90,
              bottom: 35,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RSText(
                    item.title,
                    maxLine: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TStyle.f18_B.styleWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 8),
                  RSText(
                    item.description.isNotEmpty
                        ? item.description
                        : "Tap video to play or pause",
                    maxLine: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TStyle.f12_R.styleWith(
                      color: Colors.white.withOpacity(.88),
                    ),
                  ),
                ],
              ),
            ),

            Positioned(
              right: 14,
              bottom: 35,
              child: Obx(() {
                final current = shortController.videos[widget.index];

                return Column(
                  children: [
                    _action(
                      icon: current.isLiked
                          ? Icons.favorite
                          : Icons.favorite_border,
                      text: _formatCount(current.likes),
                      color: current.isLiked ? Colors.red : Colors.white,
                      onTap: () => shortController.toggleLike(widget.index),
                    ),
                    const SizedBox(height: 16),
                    _action(
                      icon: Icons.comment_outlined,
                      text: _formatCount(current.comments),
                      color: Colors.white,
                      onTap: () {
                        shortController.addComment(widget.index);
                        _showComments();
                      },
                    ),
                    const SizedBox(height: 16),
                    _action(
                      icon: Icons.share_outlined,
                      text: _formatCount(current.shares),
                      color: Colors.white,
                      onTap: () {
                        shortController.addShare(widget.index);
                        _showShareSheet();
                      },
                    ),
                  ],
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _action({
    required IconData icon,
    required String text,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(30),
      child: Column(
        children: [
          Container(
            height: 48,
            width: 48,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(.18),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 25),
          ),
          const SizedBox(height: 5),
          RSText(
            text,
            maxLine: 1,
            overflow: TextOverflow.ellipsis,
            style: TStyle.f10_B.styleWith(
                color: Colors.white, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }

  void _showComments() {
    Get.bottomSheet(
      Container(
        height: Get.height * .65,
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Color(0xffF5F7FA),
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          children: [
            Container(
              height: 5,
              width: 45,
              decoration: BoxDecoration(
                color: Colors.grey.shade400,
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Icon(Icons.comment_outlined, color: RSColor.primary),
                const SizedBox(width: 8),
                RSText(
                  "Comments",
                  style: TStyle.f16_B.styleWith(color: RSColor.fontColor),
                ),
                const Spacer(),
                IconButton(
                  onPressed: () => Get.back(),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            Expanded(
              child: ListView(
                children: [
                  _commentTile("Rahul Kumar", "Nice video dost!", "2 min ago"),
                  _commentTile(
                      "Aman Singh", "Concept clear ho gaya.", "8 min ago"),
                  _commentTile(
                      "Priya Sharma", "Next part bhi upload karo.", "15 min ago"),
                ],
              ),
            ),
            _commentInput(),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }

  Widget _commentTile(String name, String comment, String time) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: RSColor.primary.withOpacity(.10)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: RSColor.primary.withOpacity(.12),
            child: RSText(
              name[0],
              style: TStyle.f12_B.styleWith(color: RSColor.primary),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RSText(
                  name,
                  style: TStyle.f12_B.styleWith(color: RSColor.fontColor),
                ),
                const SizedBox(height: 4),
                RSText(
                  comment,
                  style: TStyle.f11_R.styleWith(color: Colors.grey.shade700),
                ),
                const SizedBox(height: 4),
                RSText(
                  time,
                  style: TStyle.f10_R.styleWith(color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _commentInput() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: RSColor.primary.withOpacity(.15)),
      ),
      child: Row(
        children: [
          const Expanded(
            child: TextField(
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: "Add a comment...",
              ),
            ),
          ),
          CircleAvatar(
            backgroundColor: RSColor.primary,
            child: const Icon(Icons.send, color: Colors.white, size: 18),
          ),
        ],
      ),
    );
  }

  void _showShareSheet() {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(18),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
        ),
        child: Wrap(
          spacing: 22,
          runSpacing: 22,
          children: [
            _shareItem(Icons.copy, "Copy", Colors.orange),
            _shareItem(Icons.message, "WhatsApp", Colors.green),
            _shareItem(Icons.telegram, "Telegram", Colors.blue),
            _shareItem(Icons.email_outlined, "Email", Colors.red),
            _shareItem(Icons.link, "Link", RSColor.primary),
            _shareItem(Icons.more_horiz, "More", Colors.black87),
          ],
        ),
      ),
      isScrollControlled: true,
    );
  }

  Widget _shareItem(IconData icon, String title, Color color) {
    return InkWell(
      onTap: () => Get.back(),
      child: SizedBox(
        width: 78,
        child: Column(
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: color.withOpacity(.12),
              child: Icon(icon, color: color),
            ),
            const SizedBox(height: 7),
            RSText(
              title,
              textAlign: TextAlign.center,
              style: TStyle.f10_B.styleWith(color: Colors.black87),
            ),
          ],
        ),
      ),
    );
  }

  String _formatCount(int count) {
    if (count >= 1000000) {
      return "${(count / 1000000).toStringAsFixed(1)}M";
    }
    if (count >= 1000) {
      return "${(count / 1000).toStringAsFixed(1)}K";
    }
    return count.toString();
  }
}