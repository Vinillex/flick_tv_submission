abstract class ReelEvent  {
  const ReelEvent();
}

class LoadVideos extends ReelEvent {
  final int selectedId;

  const LoadVideos({required this.selectedId});

  @override
  List<Object?> get props => [selectedId];
}
