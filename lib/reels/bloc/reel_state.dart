import 'package:flick_tv_submission/home/model/video_model.dart';

abstract class ReelState {
  const ReelState();

  @override
  List<Object?> get props => [];
}

class VideoInitial extends ReelState {}

class VideoLoading extends ReelState {}

class VideoLoaded extends ReelState {
  final List<Video> videos;

  const VideoLoaded(this.videos);

  @override
  List<Object?> get props => [videos];
}

