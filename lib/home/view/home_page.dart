import 'package:flick_tv_submission/home/bloc/home_bloc.dart';
import 'package:flick_tv_submission/home/view/widgets/category_section.dart';
import 'package:flick_tv_submission/home/view/widgets/featured_carousel.dart';
import 'package:flick_tv_submission/reels/view/reel_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late HomeBloc _homeBloc;

  @override
  void initState() {
    _homeBloc = HomeBloc()..add(LoadHomeData());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      body: BlocBuilder<HomeBloc, HomeState>(
        bloc: _homeBloc,
        builder: (context, state) {
          if (state is HomeLoading) {
            return const Center(
              child: CircularProgressIndicator(
                color: Colors.red,
              ),
            );
          } else if (state is HomeLoaded) {
            final categories = state.homeData.categories;
            return CustomScrollView(
              slivers: [
                // Featured / Hero carousel
                SliverToBoxAdapter(
                  child: FeaturedCarousel(
                    videos: categories.first.videos,
                    onPressed: (video) {
                      Navigator.of(context,).push(
                        MaterialPageRoute(
                          builder: (context) {
                            return ReelsScreen(
                              selectedVideoId: video.id,
                            );
                          },
                        ),
                      );
                    },
                  ),
                ),

                // Remaining categories
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      if (index == 0) return const SizedBox.shrink();
                      final category = categories[index];
                      return CategorySection(
                        category: category,
                        onPressed: (video) {
                          Navigator.of(context,).push(
                            MaterialPageRoute(
                              builder: (context) {
                                return ReelsScreen(
                                  selectedVideoId: video.id,
                                );
                              },
                            ),
                          );
                        },
                      );
                    },
                    childCount: categories.length,
                  ),
                ),
              ],
            );
          } else {
            return const Center(
              child: Text(
                "Something went wrong",
                style: TextStyle(color: Colors.white),
              ),
            );
          }
        },
      ),
    );
  }
}
