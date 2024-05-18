import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:insta_image_viewer/insta_image_viewer.dart';
import 'package:jiffy/jiffy.dart';
import 'package:kt_course/app/navigation/navigator_define.dart';
import 'package:kt_course/common/color/color.dart';
import 'package:kt_course/common/extensions/context_extensions.dart';
import 'package:kt_course/common/extensions/iterable_extension.dart';
import 'package:kt_course/core/model/native_profile/native_profile.dart';
import 'package:kt_course/core/model/native_sentiment/native_sentiment.dart';
import 'package:kt_course/core/model/sentiment_media/sentiment_media.dart';
import 'package:kt_course/core/model/sentiment_profile_data/sentiment_profile_data.dart';
import 'package:kt_course/global/api/api_repository_provider.dart';
import 'package:kt_course/global/demo_player/demo_player_controller_provider.dart';
import 'package:kt_course/ui/widgets/avatar/avatar.dart';
import 'package:kt_course/ui/widgets/button/s_button.dart';
import 'package:kt_course/ui/widgets/makeup_text/makeup_text.dart';
import 'package:kt_course/ui/widgets/placeholder/s_placeholder.dart';
import 'package:kt_course/ui/widgets/sentiment/controller/sentiment_controller.dart';
import 'package:kt_course/ui/widgets/sentiment_song_media/sentiment_song_media.dart';
import 'package:provider/provider.dart';
import 'package:visibility_detector/visibility_detector.dart';

class SentimentWidget extends StatelessWidget {
  const SentimentWidget({
    super.key,
    required this.nativeSentiment,
    required this.profile,
  });
  final NativeSentiment nativeSentiment;
  final SentimentProfileData profile;

  @override
  Widget build(BuildContext context) {
    final ctrl =
        SentimentController(nativeSentiment: nativeSentiment, profile: profile);
    return Provider(
      create: (_) => ctrl,
      child: _Sentiment(ctrl),
    );
  }
}

class _Sentiment extends StatelessWidget
    with ApiRepositoryProvider, DemoPlayerControllerProvider {
  final SentimentController ctrl;
  const _Sentiment(this.ctrl);

  NativeSentiment get nativeSentiment => ctrl.nativeSentiment;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _avatar,
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _name,
                    _content,
                  ],
                ),
              )
            ],
          ),
        ),
        _images,
        _sentimentPlayer,
        _reactionBar,
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Divider(),
        )
      ],
    );
  }

  Widget get _avatar => Builder(builder: (context) {
        final avatar = switch (nativeSentiment.profile) {
          UserNativeProfile user => Avatar.user(user: user.data),
          ArtistNativeProfile artist => Avatar.artist(artist: artist.data),
          _ => null
        };
        return SizedBox.square(
          dimension: 50,
          child: avatar,
        );
      });

  Widget get _name => Builder(builder: (context) {
        final name = switch (nativeSentiment.profile) {
          UserNativeProfile user => user.data.name,
          ArtistNativeProfile artist => artist.data.name,
          _ => ''
        };
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              Text(
                name,
                style: context.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(
                width: 8,
              ),
              Text(
                Jiffy.parseFromMillisecondsSinceEpoch(
                        nativeSentiment.metaData.createdAt)
                    .fromNow(),
                style: context.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: context.color.onBackground.withOpacity(0.5)),
              )
            ],
          ),
        );
      });

  Widget get _content => Builder(builder: (context) {
        return Visibility(
          visible: (nativeSentiment.content ?? '').isNotEmpty,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: MakeupText(text: nativeSentiment.content ?? ''),
          ),
        );
      });

  Widget get _images => Builder(builder: (context) {
        final images = nativeSentiment.sentimentMedia
            ?.where((element) => element.type == SentimentMediaType.images)
            .map((e) => e.media)
            .expand((element) => element)
            .cast<SourceMediaItem>()
            .toList();
        return Visibility(
          visible: images?.isNotEmpty ?? false,
          child: SizedBox(
            height: 250,
            child: SingleChildScrollView(
              padding:
                  const EdgeInsets.only(left: 88, right: 16, top: 8, bottom: 8),
              scrollDirection: Axis.horizontal,
              child: Row(
                children: images
                        ?.map((e) {
                          return InstaImageViewer(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.network(
                                e.url,
                                loadingBuilder: (_, child, event) {
                                  if (event == null) {
                                    return child;
                                  }
                                  return const SPlaceholder(
                                    height: 250,
                                    width: 250,
                                  );
                                },
                              ),
                            ),
                          );
                        })
                        .cast<Widget>()
                        .interleavedInsert(const SizedBox(
                          width: 8,
                        ))
                        .toList() ??
                    [],
              ),
            ),
          ),
        );
      });

  Widget get _sentimentPlayer => Builder(builder: (context) {
        final songs = nativeSentiment.sentimentMedia
            ?.where((element) => element.type == SentimentMediaType.song)
            .map((e) => e.media)
            .expand((element) => element)
            .cast<SongMediaItem>()
            .toList();
        return Visibility(
          visible: songs?.isNotEmpty ?? false,
          child: Column(
            children: songs?.map((e) {
                  return Padding(
                    padding: const EdgeInsets.only(
                        left: 88, right: 16, top: 8, bottom: 8),
                    child: SizedBox(
                      height: 66,
                      child: FutureBuilder(
                        future: apiRepository.getNativeSongById(e.songId),
                        builder: (_, snapshot) {
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            return SPlaceholder(
                              borderRadius: BorderRadius.circular(10),
                            );
                          }
                          final data = snapshot.data;
                          if (data == null) {
                            return const SizedBox.shrink();
                          }
                          return VisibilityDetector(
                            key: Key('song-media${data.song.id}'),
                            onVisibilityChanged: (VisibilityInfo info) {
                              if (info.visibleFraction <= 0 &&
                                  demoPlayerController.song?.id ==
                                      data.song.id) {
                                demoPlayerController.stop();
                              }
                            },
                            child: SentimentSongMediaWidget(
                              nativeSong: data,
                              start: e.start,
                              end: e.end,
                            ),
                          );
                        },
                      ),
                    ),
                  );
                }).toList() ??
                [],
          ),
        );
      });

  Widget get _reactionBar => Padding(
        padding: const EdgeInsets.only(left: 88, right: 16, top: 8, bottom: 8),
        child: Row(
          children: [
            Observer(builder: (context) {
              return _buildReactionButton(
                text: '${ctrl.reactionCount}',
                icon: ctrl.isReacted
                    ? CupertinoIcons.heart_fill
                    : CupertinoIcons.suit_heart,
                iconColor: ctrl.isReacted ? Colors.redAccent : null,
                onPressed: () {
                  if (ctrl.isReacted) {
                    ctrl.removeReaction();
                  } else {
                    ctrl.addReaction();
                  }
                },
              );
            }),
            _buildReactionButton(
              text: '${nativeSentiment.metaData.totalComment}',
              icon: CupertinoIcons.chat_bubble,
              onPressed: () {
                nav.toSentimentComments(
                    sentiment: nativeSentiment.rawSentiment);
              },
            )
          ],
        ),
      );

  Widget _buildReactionButton({
    required String text,
    required IconData icon,
    required Function()? onPressed,
    Color? iconColor,
  }) {
    return Builder(builder: (context) {
      return Row(
        children: [
          SButton(
            expand: false,
            style: SButtonStyle.wrapItem,
            onPressed: onPressed,
            child: Icon(
              icon,
              color: iconColor ?? context.color.onBackground,
            ),
          ),
          const SizedBox(
            width: 4,
          ),
          Text(
            text,
            style: context.textTheme.labelSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(
            width: 16,
          ),
        ],
      );
    });
  }
}
