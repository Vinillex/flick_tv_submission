import 'package:flick_tv_submission/reels/bloc/reel_bloc.dart';
import 'package:flick_tv_submission/reels/view/widgets/video_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flick_tv_submission/reels/bloc/reel_event.dart';
import 'package:flick_tv_submission/reels/bloc/reel_state.dart';

class ReelsScreen extends StatefulWidget {
  final int selectedVideoId;

  const ReelsScreen({super.key, required this.selectedVideoId});

  @override
  State<ReelsScreen> createState() => _ReelsScreenState();
}

class _ReelsScreenState extends State<ReelsScreen> {
  late ReelsBloc _reelsBloc;
  late PageController _pageController;

  @override
  void initState() {
    _pageController = PageController();
    _reelsBloc = ReelsBloc();
    _reelsBloc.add(LoadVideos(selectedId: widget.selectedVideoId));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: BlocBuilder<ReelsBloc, ReelState>(
        bloc: _reelsBloc,
        builder: (context, state) {
          if (state is VideoLoading || state is VideoInitial) {
            return const Center(
              child: CircularProgressIndicator(
                color: Colors.red,
              ),
            );
          } else if (state is VideoLoaded) {
            final videos = state.videos;
            return PageView.builder(
              controller: _pageController,
              scrollDirection: Axis.vertical,
              itemCount: videos.length,
              itemBuilder: (context, index) {
                return VideoTile(
                  video: videos[index],
                  onVideoEnd: () {
                    _pageController.nextPage(
                      duration: Duration(seconds: 1),
                      curve: Curves.linear,
                    );
                  },
                );
              },
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
