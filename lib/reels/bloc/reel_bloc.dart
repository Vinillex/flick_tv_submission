import 'package:flick_tv_submission/home/model/video_model.dart';
import 'package:flick_tv_submission/reels/bloc/reel_event.dart';
import 'package:flick_tv_submission/reels/bloc/reel_state.dart';
import 'package:flick_tv_submission/reels/data/reel_data_source.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ReelsBloc extends Bloc<ReelEvent, ReelState> {
  ReelsBloc() : super(VideoInitial()) {
    on<LoadVideos>((event, emit) async {
      emit(VideoLoading());
      List<Video> allVideos = [];

        final homeData = await ReelDataSource().getReelsData();

        final categories = homeData.categories;

        // Flatten videos from all categories
        for (final category in categories) {
          allVideos.addAll(category.videos); // videos is already List<Video>
        }

        // Move selected video to the top
        final selectedIndex = allVideos.indexWhere(
          (v) => v.id == event.selectedId,
        );
        if (selectedIndex != -1) {
          final selectedVideo = allVideos.removeAt(selectedIndex);
          allVideos.insert(0, selectedVideo);
        }

        emit(VideoLoaded(allVideos));
    });
  }
}
